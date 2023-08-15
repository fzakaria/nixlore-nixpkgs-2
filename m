From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python310Packages.paddleocr: init
Date: Tue, 15 Aug 2023 10:10:07 +0000
Message-ID: <249297.rc1294418008@nixpkgs.nixlore.dev>
In-Reply-To: <249297.rc1294348460@nixpkgs.nixlore.dev>
References: <249297@nixpkgs.nixlore.dev> <249297.rc1294348460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249297#discussion_r1294418008
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/paddleocr/requirements-txt.patch b/pkgs/development/python-modules/paddleocr/requirements-txt.patch
> @@ -0,0 +1,26 @@
> [...]
> + pyclipper
> + lmdb
> + tqdm
> + numpy
> +-visualdl
> + rapidfuzz
> +-opencv-python==4.6.0.66
> +-opencv-contrib-python==4.6.0.66

Yes, `opencv4` includes `opencv-contrib-python`.
https://github.com/NixOS/nixpkgs/blob/6e287913f7b1ef537c97aa301b67c34ea46b640f/pkgs/development/libraries/opencv/4.x.nix#L38
