From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libow: fix darwin build
Date: Mon, 17 May 2021 18:44:27 +0000
Message-ID: <123389.rc633778100@nixpkgs.nixlore.dev>
In-Reply-To: <123389.patch.d051dab8d1a7@nixpkgs.nixlore.dev>
References: <123389@nixpkgs.nixlore.dev> <123389.patch.d051dab8d1a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123389#discussion_r633778100
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libow/default.nix b/pkgs/development/libraries/libow/default.nix
> @@ -11,7 +11,29 @@ stdenv.mkDerivation rec {
> [...]
> +    "--disable-owpython"
> +    "--disable-zero"
> +    "--disable-owshell"
> +    "--disable-owhttpd"
> +    "--disable-owftpd"
> +    "--disable-owserver"
> +    "--disable-owperl"
> +    "--disable-owtcl"

Not your fault, you just moved it - but this line's repeated. Presumably not deliberately..
