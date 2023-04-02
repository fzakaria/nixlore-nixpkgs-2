From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] cross fixes
Date: Sun, 02 Apr 2023 14:32:04 +0000
Message-ID: <223142.rc1155322766@nixpkgs.nixlore.dev>
In-Reply-To: <223142.rc1155233558@nixpkgs.nixlore.dev>
References: <223142@nixpkgs.nixlore.dev> <223142.rc1155233558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223142#discussion_r1155322766
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11742,7 +11742,7 @@ with pkgs;
>    rmtrash = callPackage ../tools/misc/rmtrash { };
>  
>    roc-toolkit = callPackage ../development/libraries/audio/roc-toolkit {
> -    scons = sconsPackages.scons_4_1_0;
> +    scons = __splicedPackages.sconsPackages.scons_4_1_0;

thanks
