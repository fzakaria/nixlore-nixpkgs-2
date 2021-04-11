From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update kbd, add tests
Date: Sun, 11 Apr 2021 14:22:41 +0000
Message-ID: <119096.rc611196220@nixpkgs.nixlore.dev>
In-Reply-To: <119096.patch.fabdd4650344@nixpkgs.nixlore.dev>
References: <119096@nixpkgs.nixlore.dev> <119096.patch.fabdd4650344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119096#discussion_r611196220
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19593,8 +19593,6 @@ in
>  
>    kbd = callPackage ../os-specific/linux/kbd { };
>  
> -  kbdKeymaps = callPackage ../os-specific/linux/kbd/keymaps.nix { };

Please add an alias to aliases.nix.
