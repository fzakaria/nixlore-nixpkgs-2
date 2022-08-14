From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] abseil-cpp: lock in provided vocabulary types
Date: Sun, 14 Aug 2022 07:07:52 +0000
Message-ID: <186490.rc945240467@nixpkgs.nixlore.dev>
In-Reply-To: <186490.patch.6e836106570c@nixpkgs.nixlore.dev>
References: <186490@nixpkgs.nixlore.dev> <186490.patch.6e836106570c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186490#discussion_r945240467
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix
> @@ -64,9 +64,7 @@
>  
>  let
>    tg_owt = callPackage ./tg_owt.nix {
> -    abseil-cpp = abseil-cpp.override {
> -      cxxStandard = "17";
> -    };
> +    inherit abseil-cpp;

I guess you can just remove that line?
