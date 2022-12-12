From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] russ: init at unstable-2022-11-19
Date: Mon, 12 Dec 2022 14:11:16 +0000
Message-ID: <205478.rc1045875132@nixpkgs.nixlore.dev>
In-Reply-To: <205478.rc1045797238@nixpkgs.nixlore.dev>
References: <205478@nixpkgs.nixlore.dev> <205478.rc1045797238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205478#discussion_r1045875132
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/feedreaders/russ/default.nix b/pkgs/applications/networking/feedreaders/russ/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +, stdenv
> +, xorg
> +, darwin
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "russ";
> +  version = "2022-11-19-unstable";

derp. Fixed.
