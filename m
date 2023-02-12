From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] legdur: init at 0.3.0
Date: Sun, 12 Feb 2023 09:00:01 +0000
Message-ID: <215172.rc1103761229@nixpkgs.nixlore.dev>
In-Reply-To: <215172.rc1103697104@nixpkgs.nixlore.dev>
References: <215172@nixpkgs.nixlore.dev> <215172.rc1103697104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215172#discussion_r1103761229
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/legdur/default.nix b/pkgs/tools/misc/legdur/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "legdur";
> +  version = "0.3.0";
> +
> +  src = fetchCrate {
> +    inherit pname version;
> +    sha256 = "sha256-IKwEL5TKDDMX5AunRZI04MNAuv/w1pD39in8+j41P4Q=";

[This](https://github.com/NixOS/rfcs/pull/131), but it's not yet implemented, so it's only a suggestion by me and not enforceable.
