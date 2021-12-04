From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lite-xl: 2.0.1 -> 2.0.3
Date: Sat, 04 Dec 2021 18:39:32 +0000
Message-ID: <147335.rc762453749@nixpkgs.nixlore.dev>
In-Reply-To: <147335.rc756811392@nixpkgs.nixlore.dev>
References: <147335@nixpkgs.nixlore.dev> <147335.rc756811392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147335#discussion_r762453749
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/lite-xl/default.nix b/pkgs/applications/editors/lite-xl/default.nix
> @@ -16,30 +16,18 @@
> [...]
> -    sha256 = "sha256-+RbmT6H/5Ldhv3qOClxMjCSGMudbkGtkjo2SpGqExao=";
> +    sha256 = "sha256-8Hw2zDYynWG/NwxtWgbEVUCzrtRVkOhwtsisURNqUn8=";
>    };
>  
>    patches = [
> -    # Fixes compatibility with Lua5.2, remove patch when PR merged
> -    # https://github.com/lite-xl/lite-xl/pull/435
> -    (fetchpatch {

> It was merged but not included in the v2.0.3 release, so we still need this to the package to work.

Why not keep fetching it with `fetchpatch` then? I think we generally prefer not having in-tree patches if they can be fetched from somewhere else or upstreamed.
