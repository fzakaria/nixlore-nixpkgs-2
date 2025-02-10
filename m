From: "sylvorg" <sylvorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meson: build fails with python 3.12
Date: Mon, 10 Feb 2025 01:34:02 +0000
Message-ID: <253751.c2646735681@nixpkgs.nixlore.dev>
In-Reply-To: <253751@nixpkgs.nixlore.dev>
References: <253751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253751#issuecomment-2646735681
X-GitHub-Login: sylvorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got it. Do you have any advice on how to fix it? Perhaps add an overlay to touch all files before building the package?

`EDIT:` Also, it says `error: builder for '/nix/store/galpnn3cisnv3n3rj5pici4a51md2iwx-meson-1.6.0.drv' failed with exit code 1`, so I don't quite know what to make of that...

`EDIT 2:` Unless they're referring to the [python312Packages.meson](https://search.nixos.org/packages?channel=24.11&from=0&size=50&sort=relevance&type=packages&query=meson) package...
