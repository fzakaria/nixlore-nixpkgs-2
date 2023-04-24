From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Arianna
Date: Mon, 24 Apr 2023 16:37:41 +0000
Message-ID: <227816.rc1175540016@nixpkgs.nixlore.dev>
In-Reply-To: <227816.rc1174637213@nixpkgs.nixlore.dev>
References: <227816@nixpkgs.nixlore.dev> <227816.rc1174637213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227816#discussion_r1175540016
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28916,6 +28916,8 @@ with pkgs;
>  
>    argo-rollouts = callPackage ../applications/networking/cluster/argo-rollouts { };
>  
> +  arianna = libsForQt5.callPackage ../applications/misc/arianna { };

Not at the moment. It depends on many kde frameworks packages which haven't been ported to Qt6 yet (baloo, kfilemetadata, kirigami-addons, etc.).
