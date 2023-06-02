From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photofield: init at 0.10.3
Date: Fri, 02 Jun 2023 16:51:56 +0000
Message-ID: <235265.rc1214603935@nixpkgs.nixlore.dev>
In-Reply-To: <235265.patch.ab0e7fbedceb@nixpkgs.nixlore.dev>
References: <235265@nixpkgs.nixlore.dev> <235265.patch.ab0e7fbedceb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235265#discussion_r1214603935
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5585,6 +5585,8 @@ with pkgs;
>  
>    photon = callPackage ../tools/networking/photon { };
>  
> +  photofield = callPackage ../servers/photofield { };

Please sort it alphabetically. This entry should not be after `photon`, please move it to the right place and I'll proceed further.
