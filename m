From: "heywoodlh" <heywoodlh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetporch init at unstable-2023-10-16
Date: Fri, 20 Oct 2023 16:53:17 +0000
Message-ID: <258879.rc1367259780@nixpkgs.nixlore.dev>
In-Reply-To: <258879.rc1365001797@nixpkgs.nixlore.dev>
References: <258879@nixpkgs.nixlore.dev> <258879.rc1365001797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258879#discussion_r1367259780
X-GitHub-Login: heywoodlh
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

So would I put the package in `pkgs/by-name/je/jetporch/package.nix` instead of `pkgs/tools/admin/jetporch/default.nix`?
