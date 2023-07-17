From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.detectron2: cleanup
Date: Mon, 17 Jul 2023 13:37:48 +0000
Message-ID: <243873.rc1265369409@nixpkgs.nixlore.dev>
In-Reply-To: <243873.patch.c58a147c50f8@nixpkgs.nixlore.dev>
References: <243873@nixpkgs.nixlore.dev> <243873.patch.c58a147c50f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243873#discussion_r1265369409
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/detectron2/default.nix b/pkgs/development/python-modules/detectron2/default.nix
> @@ -79,14 +83,27 @@ buildPythonPackage {
>      iopath
>      omegaconf
>      hydra-core
> -    black

There seems to be a method that uses black.
https://github.com/facebookresearch/detectron2/blob/47d8ed7a1bd999719825f2e8a11d5b2828bc02c4/detectron2/config/lazy.py#L390
