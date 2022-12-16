From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/21]_rocm-related:_5.4.0_=E2=86=92_5.4.1_&_various?= =?utf-8?q?_fixes/changes?=
Date: Fri, 16 Dec 2022 19:36:56 +0000
Message-ID: <206421.rc1051093928@nixpkgs.nixlore.dev>
In-Reply-To: <206421.rc1051091173@nixpkgs.nixlore.dev>
References: <206421@nixpkgs.nixlore.dev> <206421.rc1051091173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206421#discussion_r1051093928
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1320,6 +1320,7 @@ mapAliases ({
>    rng_tools = throw "'rng_tools' has been renamed to/replaced by 'rng-tools'"; # Converted to throw 2022-02-22
>    robomongo = throw "'robomongo' has been renamed to/replaced by 'robo3t'"; # Converted to throw 2022-02-22
>    rockbox_utility = rockbox-utility; # Added 2022-03-17
> +  rocm-llvm-llvm = llvmPackages_rocm.llvm; # For update script

I couldn't find any other sane way to do it, so yes.
Is there any difference between a package directly referencing another without any change and an alias?
