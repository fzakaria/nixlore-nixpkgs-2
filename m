From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cinnamon crashes and breaks when launching "Virtual keyboard"
Date: Wed, 28 Oct 2020 07:12:18 +0000
Message-ID: <101881.c717747202@nixpkgs.nixlore.dev>
In-Reply-To: <101881@nixpkgs.nixlore.dev>
References: <101881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101881#issuecomment-717747202
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
dconf load / << EOF
[org/cinnamon/desktop/a11y/applications]
screen-keyboard-enabled=false
screen-reader-enabled=false
EOF
```
