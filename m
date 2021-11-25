From: "sefidel" <sefidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lite-xl: 2.0.1 -> 2.0.3
Date: Thu, 25 Nov 2021 12:21:52 +0000
Message-ID: <147335.rc756842954@nixpkgs.nixlore.dev>
In-Reply-To: <147335.rc756811392@nixpkgs.nixlore.dev>
References: <147335@nixpkgs.nixlore.dev> <147335.rc756811392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147335#discussion_r756842954
X-GitHub-Login: sefidel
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

You mean the one that I replaced with the .patch file?
It was merged but not included in the v2.0.3 release, so we still need this to the package to work. Pretty sure we can remove this on v2.0.4, though.
