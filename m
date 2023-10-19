From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetporch init at unstable-2023-10-16
Date: Thu, 19 Oct 2023 06:53:09 +0000
Message-ID: <258879.rc1365001797@nixpkgs.nixlore.dev>
In-Reply-To: <258879.r1686855955@nixpkgs.nixlore.dev>
References: <258879@nixpkgs.nixlore.dev> <258879.r1686855955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258879#discussion_r1365001797
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9551,6 +9551,8 @@ with pkgs;
>  
>    jet = callPackage ../development/tools/jet { };
>  
> +  jetporch = callPackage ../tools/admin/jetporch { };
> +

I think the new best practice is to have packages in pkgs/by-name.
For jetporch, the location would be `pkgs/by-name/je/jetporch/package.nix`.
That way you do not need to add the package to all-packages.nix
