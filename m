From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mix2nix: init at 0.1.2
Date: Mon, 17 May 2021 20:55:54 +0000
Message-ID: <121555.rc633863506@nixpkgs.nixlore.dev>
In-Reply-To: <121555.patch.9854504df891@nixpkgs.nixlore.dev>
References: <121555@nixpkgs.nixlore.dev> <121555.patch.9854504df891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121555#discussion_r633863506
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mix2nix/default.nix b/pkgs/development/tools/mix2nix/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "mix2nix";
> +  version = "0.1.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "ydlr";
> +    repo = "mix2nix";
> +    rev = "b153a252f0689d3f6919e16c2df2fb3b6bcc9d2a";

this needs to be updated to the version after the fix for `ssl_fun` thing
