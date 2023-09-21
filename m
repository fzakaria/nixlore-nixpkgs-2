From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: replaceStdenv & pyhton & old gccStdenv & gcc10Stdenv
Date: Thu, 21 Sep 2023 06:04:43 +0000
Message-ID: <256433.c1728908821@nixpkgs.nixlore.dev>
In-Reply-To: <256433@nixpkgs.nixlore.dev>
References: <256433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256433#issuecomment-1728908821
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gfortran is used here, which isn't changed by replaceStdenv https://github.com/NixOS/nixpkgs/blob/47e16949188b478df47bd18be4e52b34f2b2a830/pkgs/development/python-modules/scipy/default.nix#L11

you can override it to `gfortran10`
