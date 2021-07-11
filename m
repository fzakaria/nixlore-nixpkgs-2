From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ic-keysmith: init at 1.6.0
Date: Sun, 11 Jul 2021 15:01:06 +0000
Message-ID: <129894.rc667494372@nixpkgs.nixlore.dev>
In-Reply-To: <129894.patch.11863820b2c4@nixpkgs.nixlore.dev>
References: <129894@nixpkgs.nixlore.dev> <129894.patch.11863820b2c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129894#discussion_r667494372
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ic-keysmith/default.nix b/pkgs/tools/security/ic-keysmith/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    repo = "keysmith";
> +    rev = "v${version}";
> +    sha256 = "1z0sxirk71yabgilq8v5lz4nd2bbm1xyrd5zppif8k9jqhr6v3v3";
> +  };
> +
> +  vendorSha256 = "1p0r15ihmnmrybf12cycbav80sdj2dv2kry66f4hjfjn6k8zb0dc";
> +
> +  runVend = false;

A comment explaining why these aren't being ran might be nice.
