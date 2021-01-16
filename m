From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Sat, 16 Jan 2021 02:14:02 +0000
Message-ID: <108562.rc558765121@nixpkgs.nixlore.dev>
In-Reply-To: <108562.rc558592884@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.rc558592884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r558765121
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/octave-modules/zeromq/default.nix b/pkgs/development/octave-modules/zeromq/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +}:
> +
> +buildOctavePackage rec {
> +  pname = "zeromq";
> +  version = "1.5.2";
> +
> +  src = fetchurl {
> +    url = "https://octave.sourceforge.io/download.php?package=${pname}-${version}.tar.gz";

I have not. Is that a preferred way of downloading these tarballs? Or is that because this link actually redirects the `curl` command to `mirror://sourceforge`?
