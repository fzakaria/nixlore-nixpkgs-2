From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter.engine: init
Date: Tue, 24 Jan 2023 21:14:24 +0000
Message-ID: <212328.rc1085929141@nixpkgs.nixlore.dev>
In-Reply-To: <212328.rc1085927832@nixpkgs.nixlore.dev>
References: <212328@nixpkgs.nixlore.dev> <212328.rc1085927832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212328#discussion_r1085929141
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

Flutter is for the `flutter` command which you use for managing and building applications. Flutter engine is the actual engine which has the DartVM and actual code for running a Flutter program.
