From: "mmusnjak" <mmusnjak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache_datasketches: init at 1.6.0
Date: Fri, 02 Jun 2023 09:19:21 +0000
Message-ID: <234987.rc1214134096@nixpkgs.nixlore.dev>
In-Reply-To: <234987.rc1213350317@nixpkgs.nixlore.dev>
References: <234987@nixpkgs.nixlore.dev> <234987.rc1213350317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234987#discussion_r1214134096
X-GitHub-Login: mmusnjak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/apache_datasketches.nix b/pkgs/servers/sql/postgresql/ext/apache_datasketches.nix
> @@ -0,0 +1,68 @@
> [...]
> +    hash = "sha256-vPoFzRxOXlEAiiHH9M5S6255ahzaKsGNYS0cdHwrRYw=";
> +  };
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "apache_datasketches";
> +  version = "1.6.0";
> +
> +  src = fetchFromGitHub {

I think i got this working with `srcs` now.
