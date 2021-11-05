From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/google-compute-config: fix module
Date: Fri, 05 Nov 2021 17:03:32 +0000
Message-ID: <144761.rc743835591@nixpkgs.nixlore.dev>
In-Reply-To: <144761.patch.60d8f39f1c85@nixpkgs.nixlore.dev>
References: <144761@nixpkgs.nixlore.dev> <144761.patch.60d8f39f1c85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144761#discussion_r743835591
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/google-compute-guest-configs/default.nix b/pkgs/tools/virtualization/google-compute-guest-configs/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  dontConfigure = true;
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    # allows to install the package in `services.udev.packages` in NixOS

The comment is not quite right. We need more than just the directory.
