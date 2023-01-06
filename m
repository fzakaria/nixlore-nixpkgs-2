From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mongodb-4_0: drop
Date: Fri, 06 Jan 2023 13:03:29 +0000
Message-ID: <209191.rc1063418820@nixpkgs.nixlore.dev>
In-Reply-To: <209191.patch.3a8a14d894a4@nixpkgs.nixlore.dev>
References: <209191@nixpkgs.nixlore.dev> <209191.patch.3a8a14d894a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209191#discussion_r1063418820
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/unifi-video.nix b/nixos/modules/services/video/unifi-video.nix
> @@ -123,7 +123,7 @@ in
>  
>      mongodbPackage = mkOption {
>        type = types.package;
> -      default = pkgs.mongodb-4_0;
> +      default = pkgs.mongodb-4_2;

Is this a change we should mention in the release notes?
I never used mongodb, so I don't know.
