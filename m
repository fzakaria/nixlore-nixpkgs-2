From: "evanreichard" <evanreichard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim and coc-python: no python interpreter
Date: Mon, 14 Nov 2022 22:33:46 +0000
Message-ID: <98166.c1314498049@nixpkgs.nixlore.dev>
In-Reply-To: <98166@nixpkgs.nixlore.dev>
References: <98166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98166#issuecomment-1314498049
X-GitHub-Login: evanreichard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know this is outdated but a search dropped me here and I wanted to document the fix that worked for me for those in the future. (NixOS newbie as well)

Turns out in 2022 `coc-python` is archived and you should be using `coc-pyright`. I didn't have to play with `extraPython3Packages` or `extraPackages` at all. Once I replaced `coc-python` with `coc-pyright` all was good.
