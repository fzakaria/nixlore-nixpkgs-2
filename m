From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-hypervisor: 32.0 -> 33.0
Date: Tue, 11 Jul 2023 22:58:43 +0000
Message-ID: <242111.rc1260364673@nixpkgs.nixlore.dev>
In-Reply-To: <242111.patch.080fed44601c@nixpkgs.nixlore.dev>
References: <242111@nixpkgs.nixlore.dev> <242111.patch.080fed44601c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242111#discussion_r1260364673
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/cloud-hypervisor/default.nix b/pkgs/applications/virtualization/cloud-hypervisor/default.nix
> @@ -2,27 +2,28 @@
> [...]
>      rev = "v${version}";
> -    sha256 = "aSBzbxL9TOYVQUZBgHI8GHELfx9avRDHh/MWmN+/nY0=";
> +    sha256 = "sha256-ODhiK0lAN5G9FLBjIdvDl9ya5JKwg8Sv06iDkt44vWc=";
>    };
>  
>    cargoLock = {
> -    lockFile = ./Cargo.lock;
> +    lockFile = src + "/Cargo.lock";

That triggers IFD and does not work
