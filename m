From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/programs/dconf: redesign profiles
Date: Thu, 06 Apr 2023 21:53:48 +0000
Message-ID: <189099.rc1160287466@nixpkgs.nixlore.dev>
In-Reply-To: <189099.rc1160225369@nixpkgs.nixlore.dev>
References: <189099@nixpkgs.nixlore.dev> <189099.rc1160225369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189099#discussion_r1160287466
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3703,6 +3703,8 @@ with pkgs;
>  
>    dconf = callPackage ../development/libraries/dconf { };
>  
> +  dconf-utils = callPackage ../development/libraries/dconf/utils.nix { };

~~It is only tiny because it is very incomplete. We will eventually want something like https://github.com/nix-community/home-manager/blob/ec06f419af79207b33d797064dfb3fc9dbe1df4a/modules/lib/gvariant.nix~~ Never mind, was looking at a wrong file.
