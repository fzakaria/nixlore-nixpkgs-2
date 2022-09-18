From: "MrTarantoga" <MrTarantoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quarto: init at 1.1.189
Date: Sun, 18 Sep 2022 17:29:27 +0000
Message-ID: <186697.rc973752249@nixpkgs.nixlore.dev>
In-Reply-To: <186697.rc966097611@nixpkgs.nixlore.dev>
References: <186697@nixpkgs.nixlore.dev> <186697.rc966097611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186697#discussion_r973752249
X-GitHub-Login: MrTarantoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -36449,4 +36449,6 @@ with pkgs;
>    swift-corelibs-libdispatch = callPackage ../development/libraries/swift-corelibs-libdispatch { };
>  
>    swaysettings = callPackage ../applications/misc/swaysettings { };
> +
> +  quarto = callPackage ../development/libraries/quarto { };

There are not all files sorted alphabetical. Also I do not identify a special library section. I hope that is what you mean: https://github.com/NixOS/nixpkgs/pull/186697/commits/32c7b9f30803b692156e53226e46f68055cbb6bb
