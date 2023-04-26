From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fusesoc: init at 1.12.0
Date: Wed, 26 Apr 2023 23:01:45 +0000
Message-ID: <215001.rc1178474777@nixpkgs.nixlore.dev>
In-Reply-To: <215001.rc1148543956@nixpkgs.nixlore.dev>
References: <215001@nixpkgs.nixlore.dev> <215001.rc1148543956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215001#discussion_r1178474777
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3725,6 +3725,8 @@ self: super: with self; {
>  
>    fusepy = callPackage ../development/python-modules/fusepy { };
>  
> +  fusesoc = callPackage ../development/python-modules/fusesoc { };

> What about in `pkgs/top-level/aliases.nix`? That way people can use the python311 version if they need to for whatever reason.

New names should not be directly added to aliases
