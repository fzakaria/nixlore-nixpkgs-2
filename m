From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.jax: 0.3.6 -> 0.3.16
Date: Wed, 27 Jul 2022 03:24:44 +0000
Message-ID: <183051.rc930583016@nixpkgs.nixlore.dev>
In-Reply-To: <183051.patch.6bff360532ce@nixpkgs.nixlore.dev>
References: <183051@nixpkgs.nixlore.dev> <183051.patch.6bff360532ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183051#discussion_r930583016
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -156,7 +163,7 @@ let
>      # Copy-paste from TF derivation.
>      # Most of these are not really used in jaxlib compilation but it's simpler to keep it
>      # 'as is' so that it's more compatible with TF derivation.

Per the comment, I synced `TF_SYSTEM_LIBS` with the current TF derivation
