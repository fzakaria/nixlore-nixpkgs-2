From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmm: init at 7.7.0
Date: Thu, 08 Sep 2022 07:50:16 +0000
Message-ID: <188970.c1240355486@nixpkgs.nixlore.dev>
In-Reply-To: <188970@nixpkgs.nixlore.dev>
References: <188970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188970#issuecomment-1240355486
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If the python package can't be imported it is likely broken and does not work correct.

The python bindings are now optionally built in addition to the C++/C/Fortran bindings in `stdenv.mkDerivation` and `toPythonModule` is called on top to get the python package. This can be imported afterwards from a nix-shell normally.
