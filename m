From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teensy-cmake-macros: init at unstable-2023-04-15
Date: Mon, 14 Aug 2023 20:01:45 +0000
Message-ID: <248797.rc1293914737@nixpkgs.nixlore.dev>
In-Reply-To: <248797.r1577562244@nixpkgs.nixlore.dev>
References: <248797@nixpkgs.nixlore.dev> <248797.r1577562244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248797#discussion_r1293914737
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/teensy-cmake-macros/default.nix b/pkgs/development/libraries/teensy-cmake-macros/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "teensy-cmake-macros";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "newdigate";
> +    repo = "teensy-cmake-macros";
> +    rev = "dc401ed23e6e13a9db3cd2a65f611a4738df3b0e";

Why aren't you using `version` here?
