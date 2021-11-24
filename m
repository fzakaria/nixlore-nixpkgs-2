From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] Darwin stdenv bump LLVM to 11
Date: Wed, 24 Nov 2021 17:25:41 +0000
Message-ID: <126411.rc756294129@nixpkgs.nixlore.dev>
In-Reply-To: <126411.rc755611380@nixpkgs.nixlore.dev>
References: <126411@nixpkgs.nixlore.dev> <126411.rc755611380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126411#discussion_r756294129
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
> @@ -113,6 +113,7 @@ qtModule {
>    ] ++ lib.optionals stdenv.isDarwin [
>      "-DMAC_OS_X_VERSION_MAX_ALLOWED=MAC_OS_X_VERSION_10_12"
>      "-DMAC_OS_X_VERSION_MIN_REQUIRED=MAC_OS_X_VERSION_10_12"
> +    "-Wno-elaborated-enum-base"

I rebased on a more recent staging-next commit in preparation of more evaluations. Hope it doesn't mess up reviews.
