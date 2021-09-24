From: "GRBurst" <GRBurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] runescape: init at 2.2.9
Date: Fri, 24 Sep 2021 10:34:18 +0000
Message-ID: <139193.rc715502924@nixpkgs.nixlore.dev>
In-Reply-To: <139193.rc715403009@nixpkgs.nixlore.dev>
References: <139193@nixpkgs.nixlore.dev> <139193.rc715403009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139193#discussion_r715502924
X-GitHub-Login: GRBurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/runescape3/default.nix b/pkgs/games/runescape3/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://content.runescape.com/downloads/ubuntu/pool/non-free/r/${pname}/${pname}_${version}_amd64.deb";
> +    sha256 = "0r5v1pwh0aas31b1d3pkrc8lqmqz9b4fml2b4kxmg5xzp677h271";
> +  };
> +
> +  runescape = stdenv.mkDerivation {
> +    name = pname;

true, can do that. but then I also have to call it with `stdenv.mkDerivation rec {...}` instead of `stdenv.mrDerivation {...}`
