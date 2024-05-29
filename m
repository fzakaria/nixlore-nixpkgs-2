From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] clang-tools: move into llvmPackages
Date: Wed, 29 May 2024 18:58:59 +0000
Message-ID: <191698.rc1619348164@nixpkgs.nixlore.dev>
In-Reply-To: <191698.r2086180631@nixpkgs.nixlore.dev>
References: <191698@nixpkgs.nixlore.dev> <191698.r2086180631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191698#discussion_r1619348164
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -234,6 +234,10 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>    To be able to play DRM protected content in `chromium` now, you have to explicitly opt-in as originally intended using `chromium.override { enableWideVine = true; }`.
>    This override was added almost 10 years ago.
> 
> +- `clang-tools_<version>` packages have been moved into `llvmPackages_<version>` (i.e. `clang-tools_18` is now `llvmPackages_18.clang-tools`).
> +  - For convenience, the top-level `clang-tools` attribute remains and is now bound to `llvmPackages.clang-tools`.
> +  - Top-level `clang_tools_<version>` attributes are now aliases; these will be removed in a future release.
> +

Since we're not backporting this PR we should move this to the [24.11 release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md#backward-incompatibilities-sec-release-2411-incompatibilities).
