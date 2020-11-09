From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonmail-bridge: 1.2.3-1 -> 1.5.0
Date: Mon, 09 Nov 2020 17:20:10 +0000
Message-ID: <103037.c724154260@nixpkgs.nixlore.dev>
In-Reply-To: <103037@nixpkgs.nixlore.dev>
References: <103037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103037#issuecomment-724154260
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Also, have you tested this binary on Darwin?
> 
> [No](https://github.com/NixOS/nixpkgs/pull/103037#discussion_r519042911), I wasn't able to test it on something else than `x86_64-linux`.

No worries, I tested it for you:

```
$ nixpkgs-review pr 103037
[...]
$ ./results/protonmail-bridge/bin/protonmail-bridge --version
INFO[0000] Run app                                       appName="ProtonMail Bridge" args="[./results/protonmail-bridge/bin/protonmail-bridge --version]" build="2020-11-09T17:18:11+0000" pkg=cmd revision= runtime=darwin version=1.4.5-git
ProtonMail Bridge version 1.4.5-git () 2020-11-09T17:18:11+0000
```
