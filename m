From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] JetBrains JECF aarch64 linux
Date: Mon, 04 Sep 2023 19:38:46 +0000
Message-ID: <250152.rc1315176239@nixpkgs.nixlore.dev>
In-Reply-To: <250152.patch.14018c016300@nixpkgs.nixlore.dev>
References: <250152@nixpkgs.nixlore.dev> <250152.patch.14018c016300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250152#discussion_r1315176239
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/jetbrains-jdk/jcef.nix b/pkgs/development/compilers/jetbrains-jdk/jcef.nix
> @@ -73,6 +73,25 @@ let rpath = lib.makeLibraryPath [
>  ];
>  
>  buildType = if debugBuild then "Debug" else "Release";
> +lookupTable = {
> +  "x86_64-linux" = {
> +    clang_format_version = "dd736afb28430c9782750fc0fd5f0ed497399263";

It looks like these  (clang_format_*) don't vary by system so didn't need moved.
