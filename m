From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firebird: 2.5.7 -> 2.5.9, init 3.0.7, init 4.0.0-rc1
Date: Sat, 15 May 2021 19:39:04 +0000
Message-ID: <121546.rc632998084@nixpkgs.nixlore.dev>
In-Reply-To: <121546.rc632989870@nixpkgs.nixlore.dev>
References: <121546@nixpkgs.nixlore.dev> <121546.rc632989870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121546#discussion_r632998084
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/firebird/default.nix b/pkgs/servers/firebird/default.nix
> @@ -1,91 +1,97 @@
> [...]
> +  '';
> +
> +}; in {
> +
> +  firebird_2_5 = stdenv.mkDerivation (base // rec {
> +    version = "2.5.9";
> +
> +    src = fetchFromGitHub (base.src // {

Done.
