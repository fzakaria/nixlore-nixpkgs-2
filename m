From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Mon, 20 Feb 2023 14:00:39 +0000
Message-ID: <216245.rc1111995542@nixpkgs.nixlore.dev>
In-Reply-To: <216245.rc1111982513@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.rc1111982513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r1111995542
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/linux-enable-ir-emitter/default.nix b/pkgs/applications/system/linux-enable-ir-emitter/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +, opencv
> +, pkg-config
> +, python3
> +}:
> +let
> +  pythonInUse =
> +    python3.withPackages
> +      (p: [ p.face_recognition (p.opencv4.override { enableGtk3 = true; }) ]);

Sounds good.
