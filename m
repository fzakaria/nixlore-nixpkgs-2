From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubports-click: init at 22-02-2023
Date: Sun, 26 Feb 2023 12:31:05 +0000
Message-ID: <218182.rc1118076846@nixpkgs.nixlore.dev>
In-Reply-To: <218182.patch.e9c3f417dd0f@nixpkgs.nixlore.dev>
References: <218182@nixpkgs.nixlore.dev> <218182.patch.e9c3f417dd0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218182#discussion_r1118076846
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14254,6 +14254,8 @@ with pkgs;
>  
>    clickable = python3Packages.callPackage ../development/tools/clickable { };
>  
> +  ubports-click = python3Packages.callPackage ../development/tools/click { };

Nit: Not alphabetically ordered anymore (although the order in that file is already kinda all over the place… eeh)
