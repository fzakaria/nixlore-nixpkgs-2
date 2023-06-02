From: "COLAMAroro" <COLAMAroro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] banana-vera: init at 1.3.0
Date: Fri, 02 Jun 2023 09:04:59 +0000
Message-ID: <235454.rc1214119851@nixpkgs.nixlore.dev>
In-Reply-To: <235454.patch.bbe26112d429@nixpkgs.nixlore.dev>
References: <235454@nixpkgs.nixlore.dev> <235454.patch.bbe26112d429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235454#discussion_r1214119851
X-GitHub-Login: COLAMAroro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -433,6 +433,10 @@ with pkgs;
>  
>    checkpwn = callPackage ../tools/misc/checkpwn { };
>  
> +  vera = callPackage ../development/tools/analysis/vera { };
> +
> +  vera-epitech = callPackage ../development/tools/analysis/vera/epitech.nix { };

I think there should be another opinion on this, but maybe consider renaming this to `banana-vera` ?

Epitech is the upstream maintainer, but the fork itself is called `banana-vera`
