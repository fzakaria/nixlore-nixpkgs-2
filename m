From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aerc: 0.4.0 -> 0.5.2
Date: Sun, 15 Nov 2020 15:12:16 +0000
Message-ID: <103472.c727585145@nixpkgs.nixlore.dev>
In-Reply-To: <103472@nixpkgs.nixlore.dev>
References: <103472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103472#issuecomment-727585145
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this PR and it seems to work for me because I already have an aerc configuration, but if I delete it (i.e. if I do `rm .config/aerc/*`) then it doesn't work anymore. Instead, it shows this error:

```
$ aerc
Failed to load config: Unable to load default styleset: Can't find styleset "default" in any of [@SHAREDIR@/stylesets/]
```
