From: "int-index" <int-index@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libdevil+pkgsMusl: cannot find -ldeflate
Date: Sat, 31 Jul 2021 16:58:12 +0000
Message-ID: <132218.c890375132@nixpkgs.nixlore.dev>
In-Reply-To: <132218@nixpkgs.nixlore.dev>
References: <132218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132218#issuecomment-890375132
X-GitHub-Login: int-index
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking into this. There may be more factors at play than I assumed. I was definitely getting this error when working on https://github.com/nh2/static-haskell-nix which uses `pkgsMusl`, but maybe one of the overrides there causes the issue to surface.

In any case, `-ldeflate` is one of the options passed to `g++`, so `libdeflate` should be in `buildInputs`, right?
