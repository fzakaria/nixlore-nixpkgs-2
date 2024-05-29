From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] clang-tools: move into llvmPackages
Date: Wed, 29 May 2024 13:58:13 +0000
Message-ID: <191698.rc1618942785@nixpkgs.nixlore.dev>
In-Reply-To: <191698.rc1616697100@nixpkgs.nixlore.dev>
References: <191698@nixpkgs.nixlore.dev> <191698.rc1616697100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191698#discussion_r1618942785
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -563,6 +563,12 @@ can now be used to disable the upstream fallback servers entirely by setting it
> [...]
>  - `virtialisation.incus` now defaults to the newly-added `incus-lts` release (v6.0.x). Users who wish to continue using the non-LTS release will need to set `virtualisation.incus.package = pkgs.incus`. Stable release users are encouraged to stay on the LTS release as non-LTS releases will by default not be backported.
> 
> +- Move `clang-tools` into `llvmPackages`.
> +
> +  Alias `clang-tools_<version>` to `llvmPackages_<version>.clang-tools`; remove in future releases.
> +
> +  For users' convenience, keep the top-level attribute `clang-tools` and specify it as `llvmPackages.clang-tools`.
> +

Addressed.
