From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swc: 0.91.19 -> 0.91.67
Date: Fri, 01 Sep 2023 00:51:42 +0000
Message-ID: <252534.rc1312421528@nixpkgs.nixlore.dev>
In-Reply-To: <252534.rc1311859543@nixpkgs.nixlore.dev>
References: <252534@nixpkgs.nixlore.dev> <252534.rc1311859543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252534#discussion_r1312421528
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/swc/default.nix b/pkgs/development/tools/swc/default.nix
> @@ -5,15 +5,18 @@
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "swc";
> -  version = "0.91.19";
> +  version = "0.91.67";
> +
> +  # swc depends on nightly features
> +  RUSTC_BOOTSTRAP = 1;

fixed in https://github.com/NixOS/nixpkgs/pull/252534/commits/15b50c89131018ef7c4cdd94a0edc115bf21ea62
