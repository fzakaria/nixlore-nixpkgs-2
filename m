From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] artim-dark: init at unstable-2021-12-29
Date: Sun, 06 Feb 2022 23:52:35 +0000
Message-ID: <157436.rc800251338@nixpkgs.nixlore.dev>
In-Reply-To: <157436.patch.fa0e7ec94400@nixpkgs.nixlore.dev>
References: <157436@nixpkgs.nixlore.dev> <157436.patch.fa0e7ec94400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157436#discussion_r800251338
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4318,6 +4318,8 @@ with pkgs;
>      inherit (pkgs.darwin.apple_sdk.frameworks) PCSC;
>    };
>  
> +  artim-dark = callPackage ../data/themes/artim {};

Why is the directory artim and the attr artim-dark?
