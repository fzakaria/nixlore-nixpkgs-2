From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Mon, 20 Feb 2023 14:00:02 +0000
Message-ID: <216245.rc1111994836@nixpkgs.nixlore.dev>
In-Reply-To: <216245.rc1111981621@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.rc1111981621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r1111994836
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -30118,6 +30120,9 @@ with pkgs;
>  
>    howl = callPackage ../applications/editors/howl { };
>  
> +  howdy = callPackage ../applications/system/howdy { };
> +  howdy-pam = callPackage ../applications/system/howdy/pam.nix { };

Oops yeah, forgot to remove the call.
