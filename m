From: "yaqwsx" <yaqwsx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kikit and kicad package set
Date: Thu, 16 Nov 2023 15:18:23 +0000
Message-ID: <249464.c1814663358@nixpkgs.nixlore.dev>
In-Reply-To: <249464@nixpkgs.nixlore.dev>
References: <249464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249464#issuecomment-1814663358
X-GitHub-Login: yaqwsx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the last instructions, I was able to run both, KiKit from GUI and KiKit from CLI. The basic functionality works as expected.

The last thing is that if you want to build 3D-printed stencil (KiKit's command `kikit stencil createprinted`) it requires OpenSCAD to be installed. Which is not the case for the Nix package. However, we declare OpenSCAD as an optional dependency (mainly because of Windows). What do you think - should it or shouldn't it be included in the package?
