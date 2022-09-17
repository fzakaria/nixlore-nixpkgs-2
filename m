From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add gnome theme for qt6
Date: Sat, 17 Sep 2022 15:43:44 +0000
Message-ID: <182580.rc973599356@nixpkgs.nixlore.dev>
In-Reply-To: <182580.patch.16f0d689deae@nixpkgs.nixlore.dev>
References: <182580@nixpkgs.nixlore.dev> <182580.patch.16f0d689deae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182580#discussion_r973599356
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21489,10 +21489,8 @@ with pkgs;
>  
>    qgnomeplatform = libsForQt5.callPackage ../development/libraries/qgnomeplatform { };
>  
> -  randomx = darwin.apple_sdk_11_0.callPackage ../development/libraries/randomx { };
> -
> -  remodel = callPackage ../development/tools/remodel {
> -    inherit (darwin.apple_sdk.frameworks) Security;

Why are these packages being removed?
