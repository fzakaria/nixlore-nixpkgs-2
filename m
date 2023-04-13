From: "deemp" <deemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: New functions for pkgs.haskell.lib
Date: Thu, 13 Apr 2023 00:45:43 +0000
Message-ID: <225945.c1506150848@nixpkgs.nixlore.dev>
In-Reply-To: <225945@nixpkgs.nixlore.dev>
References: <225945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225945#issuecomment-1506150848
X-GitHub-Login: deemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I didn't like in `shellFor` was that it created a shell. I got used to [devshell](https://github.com/numtide/devshell) and didn't find an elegant way to combine a `shellFor` and a `devshell`. The workaround was to make a `cabalFor` (let's call it so) for `cabal-install` with `ghcWithPackages` on PATH so that I could use a single `cabalFor` package in a `devShell` instead of `shellFor` or `cabal-install` + `ghcWithPackages`.
