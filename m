From: "alexreinking" <alexreinking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] halide: 10.0.0 -> 14.0.0
Date: Sun, 03 Jul 2022 17:09:58 +0000
Message-ID: <180015.rc912513708@nixpkgs.nixlore.dev>
In-Reply-To: <180015.rc912512828@nixpkgs.nixlore.dev>
References: <180015@nixpkgs.nixlore.dev> <180015.rc912512828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180015#discussion_r912513708
X-GitHub-Login: alexreinking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6959,7 +6959,7 @@ with pkgs;
>    halibut = callPackage ../tools/typesetting/halibut { };
>  
>    halide = callPackage ../development/compilers/halide {
> -    llvmPackages = llvmPackages_9;
> +    llvmPackages = llvmPackages_12;

> since you seem knowledgeable about Halide

I am a maintainer of Halide and wrote my Master's thesis on it :)

> could you please test the package to some extent?

I just moved into a new house day before yesterday, so now is not a great time. The earliest I could look at it is next Monday, July 11th.
