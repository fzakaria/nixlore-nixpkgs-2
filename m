From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alice: init at 2.003
Date: Wed, 02 Nov 2022 12:44:24 +0000
Message-ID: <198964.rc1011704026@nixpkgs.nixlore.dev>
In-Reply-To: <198964.rc1011698466@nixpkgs.nixlore.dev>
References: <198964@nixpkgs.nixlore.dev> <198964.rc1011698466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198964#discussion_r1011704026
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/alice/default.nix b/pkgs/data/fonts/alice/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +stdenv.mkDerivation (attrs: {
> +  pname = "Alice";
> +  version = "2.003";
> +
> +  outputs = [ "out" "woff2" ];
> +
> +  src = fetchzip {

We could fetch the `v2.003` tag, but the source is larger (6 MiB) than the release tarball (288 KiB) so I went with the latter.
