From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Arianna
Date: Sun, 23 Apr 2023 20:14:04 +0000
Message-ID: <227816.rc1174637213@nixpkgs.nixlore.dev>
In-Reply-To: <227816.patch.c1ed71497a1e@nixpkgs.nixlore.dev>
References: <227816@nixpkgs.nixlore.dev> <227816.patch.c1ed71497a1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227816#discussion_r1174637213
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28916,6 +28916,8 @@ with pkgs;
>  
>    argo-rollouts = callPackage ../applications/networking/cluster/argo-rollouts { };
>  
> +  arianna = libsForQt5.callPackage ../applications/misc/arianna { };

Does it run on Qt6?
