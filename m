From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygo: 0.26.0 -> 0.30.0
Date: Tue, 03 Oct 2023 09:56:02 +0000
Message-ID: <251527.rc1343837202@nixpkgs.nixlore.dev>
In-Reply-To: <251527.rc1343832054@nixpkgs.nixlore.dev>
References: <251527@nixpkgs.nixlore.dev> <251527.rc1343832054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251527#discussion_r1343837202
X-GitHub-Login: kirillrdy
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

well spotted,  release notes say that 16 is default now, but it doesn't build with 16. I only did 0.30.0 update yesterday so haven't had a chance to look into it.
