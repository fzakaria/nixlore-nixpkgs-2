From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crossplane: init at 0.5.7
Date: Mon, 09 May 2022 12:21:33 +0000
Message-ID: <172105.rc867950941@nixpkgs.nixlore.dev>
In-Reply-To: <172105.patch.fb3d02563a31@nixpkgs.nixlore.dev>
References: <172105@nixpkgs.nixlore.dev> <172105.patch.fb3d02563a31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172105#discussion_r867950941
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1938,6 +1938,8 @@ in {
>  
>    croniter = callPackage ../development/python-modules/croniter { };
>  
> +  crossplane = callPackage ../development/python-modules/crossplane { };

Do you expect this to be used as a python module? If it is just a script we don't need and want this entry.
