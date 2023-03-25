From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zf: init at 0.8.0
Date: Sat, 25 Mar 2023 00:29:03 +0000
Message-ID: <222580.rc1148169327@nixpkgs.nixlore.dev>
In-Reply-To: <222580.rc1147886949@nixpkgs.nixlore.dev>
References: <222580@nixpkgs.nixlore.dev> <222580.rc1147886949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222580#discussion_r1148169327
X-GitHub-Login: AndersonTorres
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

Sorting this 39k+-lines file is now a useless business.
