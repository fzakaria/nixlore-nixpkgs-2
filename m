From: "jacg" <jacg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] clang-tools: move into llvmPackages
Date: Tue, 28 May 2024 08:21:23 +0000
Message-ID: <191698.rc1616804143@nixpkgs.nixlore.dev>
In-Reply-To: <191698.rc1616698022@nixpkgs.nixlore.dev>
References: <191698@nixpkgs.nixlore.dev> <191698.rc1616698022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191698#discussion_r1616804143
X-GitHub-Login: jacg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -563,6 +563,12 @@ can now be used to disable the upstream fallback servers entirely by setting it
>  
>  - `virtialisation.incus` now defaults to the newly-added `incus-lts` release (v6.0.x). Users who wish to continue using the non-LTS release will need to set `virtualisation.incus.package = pkgs.incus`. Stable release users are encouraged to stay on the LTS release as non-LTS releases will by default not be backported.
>  
> +- Move `clang-tools` into `llvmPackages`.

TLDR: yes, please change the entry to match the style used throughout the rest of document.

For the 24.05 release, I was instructed to ensure that the name of the affected item appear at or near the beginning of every note (in order to make it easier to spot relevant entries when scanning the document), hence the subject-up-front indicative style is used throughout the document. This was already the prevailing style before I started editing the notes.

I would therefore argue that, in this context, all notes should follow that style, regardless of what merits other styles might have in other contexts.
