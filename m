From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: CEMU
Date: Mon, 12 Sep 2022 12:27:35 +0000
Message-ID: <188187.c1243667628@nixpkgs.nixlore.dev>
In-Reply-To: <188187@nixpkgs.nixlore.dev>
References: <188187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188187#issuecomment-1243667628
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also works without hardcoding the line number
```sh
--set NIX_REDIRECTS $out=
 ...
 sed -e 's|.*NIX_REDIRECTS.*|\0$HOME/.config/cemu|' -i $out/bin/Cemu_release
```
