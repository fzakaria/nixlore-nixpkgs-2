From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] halide: 10.0.0 -> 14.0.0
Date: Sun, 03 Jul 2022 17:52:18 +0000
Message-ID: <180015.rc912517740@nixpkgs.nixlore.dev>
In-Reply-To: <180015.rc912512828@nixpkgs.nixlore.dev>
References: <180015@nixpkgs.nixlore.dev> <180015.rc912512828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180015#discussion_r912517740
X-GitHub-Login: AtilaSaraiva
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

> > since you seem knowledgeable about Halide
> 
> I am a maintainer of Halide and wrote my Master's thesis on it :)
> 
Oh niceee :D, now that looked into your profile picture more calmly, I've watched you presentation on CppCon! Very well explained, I wish I can learn Halide for my research. Such a nice surprise to see you're involved with Nix.
> > could you please test the package to some extent?
> 
> I just moved into a new house day before yesterday, so now is not a great time. The earliest I could look at it is next Monday, July 11th.

Do not worry, whenever you are available. Let's trust my testing for now haha.
