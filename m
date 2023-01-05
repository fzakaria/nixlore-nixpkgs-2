From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openimageio: default to openimageio2, rename 1.x to openimageio_1
Date: Thu, 05 Jan 2023 02:47:38 +0000
Message-ID: <209104.r1236736087@nixpkgs.nixlore.dev>
In-Reply-To: <209104@nixpkgs.nixlore.dev>
References: <209104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209104#pullrequestreview-1236736087
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Did you forget to alias `openimageio2` or rename it in the other derivations? These pkgs still use it and break as a result:
* pkgs/applications/misc/blender/default.nix
* pkgs/development/compilers/osl/default.nix
