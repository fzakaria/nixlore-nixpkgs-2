From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdwarf_0_4: init at 0.4.0
Date: Fri, 20 May 2022 09:58:19 +0000
Message-ID: <170927.rc877967685@nixpkgs.nixlore.dev>
In-Reply-To: <170927.patch.3654935a3ac7@nixpkgs.nixlore.dev>
References: <170927@nixpkgs.nixlore.dev> <170927.patch.3654935a3ac7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170927#discussion_r877967685
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18421,6 +18421,7 @@ with pkgs;
>  
>    inherit (callPackage ../development/libraries/libdwarf { })
>      libdwarf dwarfdump;
> +  libdwarf_0_4 = callPackage ../development/libraries/libdwarf/0.4.nix { };

If the packages are very similar I think using a common nix file would be better than copying it.
