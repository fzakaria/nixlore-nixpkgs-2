From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter.engine: init
Date: Tue, 24 Jan 2023 21:38:34 +0000
Message-ID: <212328.rc1085964461@nixpkgs.nixlore.dev>
In-Reply-To: <212328.rc1085927832@nixpkgs.nixlore.dev>
References: <212328@nixpkgs.nixlore.dev> <212328.rc1085927832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212328#discussion_r1085964461
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14114,6 +14121,8 @@ with pkgs;
>  
>    fluidd = callPackage ../applications/misc/fluidd { };
>  
> +  flutter-engine = callPackage ../development/libraries/flutter-engine {};
> +
>    flutterPackages =
>      recurseIntoAttrs (callPackage ../development/compilers/flutter { });
>    flutter = flutterPackages.stable;

Well, it doesn't really have its core libraries. I think the original description or the GitHub repo's description is better than that.
