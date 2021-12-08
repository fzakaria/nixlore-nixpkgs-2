From: "jpagex" <jpagex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elm-test-rs: init at 2.0
Date: Wed, 08 Dec 2021 10:43:40 +0000
Message-ID: <149586.rc764748738@nixpkgs.nixlore.dev>
In-Reply-To: <149586.rc764741098@nixpkgs.nixlore.dev>
References: <149586@nixpkgs.nixlore.dev> <149586.rc764741098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149586#discussion_r764748738
X-GitHub-Login: jpagex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/elm-test-rs.nix b/pkgs/development/compilers/elm/packages/elm-test-rs.nix
> @@ -0,0 +1,20 @@
> [...]
> +  version = "2.0";
> +
> +  src = fetchurl {
> +    url = "https://github.com/mpizenberg/elm-test-rs/archive/v${version}.tar.gz";
> +    sha256 = "sha256:1manr42w613r9vyji7pxx5gb08jcgkdxv29qqylrqlwxa8d5dcid";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config ];

Indeed, it works without `pkg-config`. I will force-push to remove it.
