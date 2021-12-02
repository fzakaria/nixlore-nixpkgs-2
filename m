From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation.image: init
Date: Thu, 02 Dec 2021 21:24:07 +0000
Message-ID: <148186.rc761475950@nixpkgs.nixlore.dev>
In-Reply-To: <148186.rc761447841@nixpkgs.nixlore.dev>
References: <148186@nixpkgs.nixlore.dev> <148186.rc761447841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148186#discussion_r761475950
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qcow.nix b/nixos/modules/virtualisation/qcow.nix
> @@ -0,0 +1,57 @@
> [...]
> +    };
> +  };
> +
> +  config = {
> +    system.build.qcow = import ../../lib/make-disk-image.nix {
> +      inherit lib config pkgs;
> +      name = "qcow-image";
> +      format = "qcow2";

So basically you can do (a): rename and add an option for the format.
