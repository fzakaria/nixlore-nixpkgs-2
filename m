From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] safecloset: init at 1.3.0
Date: Wed, 23 Aug 2023 22:36:57 +0000
Message-ID: <250860.rc1303605202@nixpkgs.nixlore.dev>
In-Reply-To: <250860.rc1303463184@nixpkgs.nixlore.dev>
References: <250860@nixpkgs.nixlore.dev> <250860.rc1303463184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250860#discussion_r1303605202
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/safecloset/default.nix b/pkgs/applications/misc/safecloset/default.nix
> @@ -0,0 +1,41 @@
> +{ lib
> +, rustPlatform
> +, fetchFromGitHub
> +, stdenv
> +, darwin
> +, xorg

cc @Artturin Maybe you would have some opinions on this?

I'm still a bit hesitant to switch to `libxcb` directly since it is not available as a top-level attribute and feels a bit hacky/magic-y.

Either way, I don't think it should be a blocker for this PR, but I do want to know if there is a preference and how things might go in the future, so I can style nix-init accordingly.
