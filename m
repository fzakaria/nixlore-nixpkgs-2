From: "s1341" <s1341@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Support aarch64-android using minimal prebuilt components
Date: Mon, 29 Mar 2021 12:14:12 +0000
Message-ID: <117591.rc603241899@nixpkgs.nixlore.dev>
In-Reply-To: <117591.rc601897982@nixpkgs.nixlore.dev>
References: <117591@nixpkgs.nixlore.dev> <117591.rc601897982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117591#discussion_r603241899
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19441,6 +19446,8 @@ in
>  
>    lkl = callPackage ../applications/virtualization/lkl { };
>  
> +  inherit (callPackages ../os-specific/linux/kernel-headers { })
> +    makeLinuxHeaders;
>    inherit (callPackages ../os-specific/linux/kernel-headers { })
>      linuxHeaders;

Done.
