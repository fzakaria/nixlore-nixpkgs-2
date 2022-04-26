From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] release.nix: build Musl native bootstrap tools
Date: Tue, 26 Apr 2022 20:38:48 +0000
Message-ID: <169793.rc859124612@nixpkgs.nixlore.dev>
In-Reply-To: <169793.rc856369821@nixpkgs.nixlore.dev>
References: <169793@nixpkgs.nixlore.dev> <169793.rc856369821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169793#discussion_r859124612
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
> @@ -13,6 +13,7 @@
>    # The platforms for which we build Nixpkgs.
>  , supportedSystems ? [ "x86_64-linux" "x86_64-darwin" "aarch64-linux" ]
>  , limitedSupportedSystems ? [ "i686-linux" ]
> +, limitedSupportedExtraConfigs ? [ "aarch64-unknown-linux-musl" "x86_64-unknown-linux-musl" ]

Not sure I follow? I only see `systemsWithAnySupport` which is exclusively used for bootstrap-related things? Not terribly important though.
