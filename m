From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sops: 3.7.2 -> 3.7.3
Date: Thu, 12 May 2022 12:17:04 +0000
Message-ID: <172691.rc871306841@nixpkgs.nixlore.dev>
In-Reply-To: <172691.patch.c19b3473ccc5@nixpkgs.nixlore.dev>
References: <172691@nixpkgs.nixlore.dev> <172691.patch.c19b3473ccc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172691#discussion_r871306841
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sops/default.nix b/pkgs/tools/security/sops/default.nix
> @@ -2,16 +2,18 @@
> [...]
>    };
>  
> -  vendorSha256 = "sha256-00/7O9EcGojUExJPtYWndb16VqrNby/5GsVs8Ak/Isc=";
> +  vendorSha256 = "sha256-8IaE+vhVZkc9QDR6+/3eOSsuf3SYF2upNcCifbqtx14=";
> +
> +  ldflags = [ "-s" "-w" ];
>  
>    doCheck = false;

Why not enable tests?
