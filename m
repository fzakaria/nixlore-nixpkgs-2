From: "gitmeED331" <gitmeED331@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deezer
Date: Fri, 15 Nov 2024 03:03:48 +0000
Message-ID: <199763.c2477860587@nixpkgs.nixlore.dev>
In-Reply-To: <199763@nixpkgs.nixlore.dev>
References: <199763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199763#issuecomment-2477860587
X-GitHub-Login: gitmeED331
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would recommend looking at how [Deezer-enhanced](https://aur.archlinux.org/packages/deezer-enhanced-git)  is done as it has some additional, much needed improvements (such as exposing the name as "deezer" to mpris rather than "chromium").

> edit: another approach could be to use this as an upstream repo https://github.com/aunetx/deezer-linux it seems on first look to also include a build tarball step, but i am not really sure if that plays nice with the nix eco system (as we still should replace the bundled electron with ours). 

I tried this, it does not work, will not load/open.
