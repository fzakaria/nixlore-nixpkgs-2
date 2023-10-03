From: "rski" <rski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygo: 0.26.0 -> 0.30.0
Date: Tue, 03 Oct 2023 09:52:11 +0000
Message-ID: <251527.rc1343832054@nixpkgs.nixlore.dev>
In-Reply-To: <251527.patch.16ef368cfbf7@nixpkgs.nixlore.dev>
References: <251527@nixpkgs.nixlore.dev> <251527.patch.16ef368cfbf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251527#discussion_r1343832054
X-GitHub-Login: rski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17553,12 +17553,9 @@ with pkgs;
>    tinycc = darwin.apple_sdk_11_0.callPackage ../development/compilers/tinycc { };
>  
>    tinygo = callPackage ../development/compilers/tinygo {
> -    llvmPackages = llvmPackages_14;
> +    llvmPackages = llvmPackages_15;

why not 16, it's the one upstream defaults to, right?
