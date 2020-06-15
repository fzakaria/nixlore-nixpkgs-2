From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildPythonPackage: recompile bytecode for reproducibility
Date: Mon, 15 Jun 2020 17:00:48 +0000
Message-ID: <90208.c644254484@nixpkgs.nixlore.dev>
In-Reply-To: <90208@nixpkgs.nixlore.dev>
References: <90208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90208#issuecomment-644254484
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adisbladis @davhau you may want to pass `dontUsePythonRecompileBytecode = true;` in `poetry2nix` and `mach-nix`. I don't expect trouble with Python 3 but there are already some Python 2 regressions. Depending on how many there are it may be disabled altogether for Python 2.
