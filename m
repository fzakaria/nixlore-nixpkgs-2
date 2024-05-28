From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] clang-tools: move into llvmPackages
Date: Tue, 28 May 2024 07:15:28 +0000
Message-ID: <191698.rc1616715811@nixpkgs.nixlore.dev>
In-Reply-To: <191698.rc1616698022@nixpkgs.nixlore.dev>
References: <191698@nixpkgs.nixlore.dev> <191698.rc1616698022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191698#discussion_r1616715811
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -563,6 +563,12 @@ can now be used to disable the upstream fallback servers entirely by setting it
>  
>  - `virtialisation.incus` now defaults to the newly-added `incus-lts` release (v6.0.x). Users who wish to continue using the non-LTS release will need to set `virtualisation.incus.package = pkgs.incus`. Stable release users are encouraged to stay on the LTS release as non-LTS releases will by default not be backported.
>  
> +- Move `clang-tools` into `llvmPackages`.

Addressed. Thank you for pointing out.

By the way, I once received a review from @fricklerhandwerk in another PR that suggests using imperative tones when writing release notes. However, most of the entries in this edited release note use passive tones so that the target of changes becomes the first word of a sentence.

Do you think I should change the newly added entry and use a passive tone instead?
