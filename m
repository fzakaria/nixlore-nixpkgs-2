From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sway: 1.5 -> 1.6; wlroots: 1.12 -> 1.13
Date: Tue, 16 Mar 2021 20:57:17 +0000
Message-ID: <116544.rc595534884@nixpkgs.nixlore.dev>
In-Reply-To: <116544.patch.e03dde82a74b@nixpkgs.nixlore.dev>
References: <116544@nixpkgs.nixlore.dev> <116544.patch.e03dde82a74b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116544#discussion_r595534884
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/dwl/default.nix b/pkgs/applications/window-managers/dwl/default.nix
> @@ -12,8 +12,22 @@
> [...]
>  , conf ? null
>  , writeText
> +, fetchpatch
>  }:
>  
> +let
> +  totalPatches = patches ++ [
> +    (fetchpatch {

The classic "put a comment explaining the patch for each patch".

Yes, it is a draft/WIP but it doesn't mean it can be quick&dirty.
