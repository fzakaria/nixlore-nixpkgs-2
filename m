From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] clang-tools: move into llvmPackages
Date: Tue, 28 May 2024 07:34:54 +0000
Message-ID: <191698.rc1616740773@nixpkgs.nixlore.dev>
In-Reply-To: <191698.rc1616698022@nixpkgs.nixlore.dev>
References: <191698@nixpkgs.nixlore.dev> <191698.rc1616698022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191698#discussion_r1616740773
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -563,6 +563,12 @@ can now be used to disable the upstream fallback servers entirely by setting it
>  
>  - `virtialisation.incus` now defaults to the newly-added `incus-lts` release (v6.0.x). Users who wish to continue using the non-LTS release will need to set `virtualisation.incus.package = pkgs.incus`. Stable release users are encouraged to stay on the LTS release as non-LTS releases will by default not be backported.
>  
> +- Move `clang-tools` into `llvmPackages`.

As far as I know indicative mood with the subject up-front is the aim here but @fricklerhandwerk likely knows better than I do; I don't interact with the release notes much 🙂 

cc: @jacg: (context [here](https://github.com/NixOS/nixpkgs/pull/191698#discussion_r1616697100))
