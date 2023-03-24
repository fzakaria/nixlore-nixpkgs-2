From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zf: init at 0.8.0
Date: Fri, 24 Mar 2023 17:37:01 +0000
Message-ID: <222580.rc1147886949@nixpkgs.nixlore.dev>
In-Reply-To: <222580.patch.b3d14d0cb21e@nixpkgs.nixlore.dev>
References: <222580@nixpkgs.nixlore.dev> <222580.patch.b3d14d0cb21e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222580#discussion_r1147886949
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -39633,4 +39633,6 @@ with pkgs;
>    udict = callPackage ../applications/misc/udict { };
>  
>    duden = callPackage ../applications/misc/duden { };
> +
> +  zf = callPackage ../tools/misc/zf { };

Please sort this appropriately
