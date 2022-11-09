From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: revive nix_2_6
Date: Wed, 09 Nov 2022 10:27:44 +0000
Message-ID: <200357.rc1017753200@nixpkgs.nixlore.dev>
In-Reply-To: <200357.patch.915e8c66c19b@nixpkgs.nixlore.dev>
References: <200357@nixpkgs.nixlore.dev> <200357.patch.915e8c66c19b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200357#discussion_r1017753200
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -50,7 +50,10 @@ in lib.makeExtensible (self: {
>  
>    nix_2_5 = throw "nixVersions.nix_2_5 has been removed";
>  
> -  nix_2_6 = throw "nixVersions.nix_2_6 has been removed";
> +  nix_2_6 = common {

Maybe we should add a comment pointing for the bug so we don't remove this until we have it fixed.
