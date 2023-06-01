From: "mmusnjak" <mmusnjak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache_datasketches: init at 1.6.0
Date: Thu, 01 Jun 2023 13:50:46 +0000
Message-ID: <234987.rc1213189622@nixpkgs.nixlore.dev>
In-Reply-To: <234987.rc1212298110@nixpkgs.nixlore.dev>
References: <234987@nixpkgs.nixlore.dev> <234987.rc1212298110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234987#discussion_r1213189622
X-GitHub-Login: mmusnjak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/apache_datasketches.nix b/pkgs/servers/sql/postgresql/ext/apache_datasketches.nix
> @@ -0,0 +1,61 @@
> [...]
> +  cpp_sources = fetchFromGitHub {
> +    owner  = "apache";
> +    repo   = "datasketches-cpp";
> +    rev    = "refs/tags/4.1.0";
> +    sha256 = "sha256-vPoFzRxOXlEAiiHH9M5S6255ahzaKsGNYS0cdHwrRYw=";
> +  };
> +in
> +stdenv.mkDerivation rec {

@drupol Thanks for the hints! Does this look better now?
In particular, what is the right way to resolve the versions for the `cpp_sources` fetch? Does what I made look OK?
