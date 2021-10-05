From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] taler-exchange: 0.8.1 -> 0.8.5 and taler-merchant: 0.8.0 -> 0.8.3
Date: Tue, 05 Oct 2021 17:36:28 +0000
Message-ID: <140477.rc722464080@nixpkgs.nixlore.dev>
In-Reply-To: <140477.rc722013526@nixpkgs.nixlore.dev>
References: <140477@nixpkgs.nixlore.dev> <140477.rc722013526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140477#discussion_r722464080
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/taler/default.nix b/pkgs/applications/networking/taler/default.nix
> @@ -1,57 +1,103 @@
> [...]
> -    version = "0.8.0";
> -    sha256 = "sha256-scrFLXeoQirGqhc+bSQKRl84PfUvjrp1uxF7pfOIB9Q=";
> -  } {
> -    nativeBuildInputs = [ pkg-config ];
> -    buildInputs = taler-exchange.buildInputs ++ [ qrencode taler-exchange ];
> +    version = "0.8.3";
> +    src = fetchurl {
> +      url = "http://ftp.gnu.org/gnu/taler/${pname}-${version}.tar.gz";

Using mirror would be actually the right choice here.
