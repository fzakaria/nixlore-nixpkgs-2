From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udict: init at 0.1.2
Date: Sun, 05 Mar 2023 13:59:48 +0000
Message-ID: <219676.rc1125671866@nixpkgs.nixlore.dev>
In-Reply-To: <219676.patch.44172b3c66de@nixpkgs.nixlore.dev>
References: <219676@nixpkgs.nixlore.dev> <219676.patch.44172b3c66de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219676#discussion_r1125671866
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -39436,4 +39436,6 @@ with pkgs;
>    gnss-share = callPackage ../servers/gnss-share { };
>  
>    ali = callPackage ../tools/networking/ali { };
> +
> +  udict = callPackage ../tools/networking/udict { };

This is not a networking package, but a dictionary that browses the internet. It should be on `applications/misc`.
