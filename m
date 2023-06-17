From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iac: init at 0.1.7
Date: Sat, 17 Jun 2023 15:21:18 +0000
Message-ID: <238131.rc1233078202@nixpkgs.nixlore.dev>
In-Reply-To: <238131.rc1233010460@nixpkgs.nixlore.dev>
References: <238131@nixpkgs.nixlore.dev> <238131.rc1233010460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238131#discussion_r1233078202
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/iat/default.nix b/pkgs/development/tools/iat/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation (finalAttr: {
> +  pname = "iat";
> +  version = "0.1.7";
> +
> +  src = fetchurl {
> +    url = "https://cfhcable.dl.sourceforge.net/project/iat.berlios/iat-0.1.7.tar.gz";

Nice catch, done.
