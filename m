From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox gets wrong timezone on NixOS
Date: Tue, 20 Jun 2023 08:04:12 +0000
Message-ID: <238025.c1598307767@nixpkgs.nixlore.dev>
In-Reply-To: <238025@nixpkgs.nixlore.dev>
References: <238025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238025#issuecomment-1598307767
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

works if sandbox is disabled 

```
MOZ_DISABLE_CONTENT_SANDBOX=1 ./result/bin/firefox https://webbrowsertools.com/timezone/
```
