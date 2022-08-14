From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] abseil-cpp: lock in provided vocabulary types
Date: Sun, 14 Aug 2022 07:08:02 +0000
Message-ID: <186490.rc945240501@nixpkgs.nixlore.dev>
In-Reply-To: <186490.patch.26021f5885c9@nixpkgs.nixlore.dev>
References: <186490@nixpkgs.nixlore.dev> <186490.patch.26021f5885c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186490#discussion_r945240501
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6116,9 +6116,7 @@ with pkgs;
>    fcitx5-chinese-addons = libsForQt5.callPackage ../tools/inputmethods/fcitx5/fcitx5-chinese-addons.nix { };
>  
>    fcitx5-mozc = libsForQt5.callPackage ../tools/inputmethods/fcitx5/fcitx5-mozc.nix {
> -    abseil-cpp = abseil-cpp.override {
> -      cxxStandard = "17";
> -    };
> +    abseil-cpp = abseil-cpp;

Same here
