From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ben-nanonote: drop
Date: Fri, 10 Dec 2021 06:06:47 +0000
Message-ID: <149914.rc766360571@nixpkgs.nixlore.dev>
In-Reply-To: <149914.patch.cb7b02d7bda4@nixpkgs.nixlore.dev>
References: <149914@nixpkgs.nixlore.dev> <149914.patch.cb7b02d7bda4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149914#discussion_r766360571
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10982,7 +10982,7 @@ with pkgs;
>    xbursttools = callPackage ../tools/misc/xburst-tools {
>      # It needs a cross compiler for mipsel to build the firmware it will
>      # load into the Ben Nanonote
> -    gccCross = pkgsCross.ben-nanonote.buildPackages.gccCrossStageStatic;
> +    gccCross = pkgsCross.fuloongminipc.buildPackages.gccCrossStageStatic;

This hopefully fixes eval.
