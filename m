From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flashrom: Add support for Segger J-Link devices
Date: Thu, 07 Oct 2021 22:26:37 +0000
Message-ID: <140902.rc724575841@nixpkgs.nixlore.dev>
In-Reply-To: <140902.rc724564288@nixpkgs.nixlore.dev>
References: <140902@nixpkgs.nixlore.dev> <140902.rc724564288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140902#discussion_r724575841
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libjaylink/default.nix b/pkgs/development/libraries/libjaylink/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  src = fetchgit {
> +    url = "https://gitlab.zapb.de/libjaylink/libjaylink.git";
> +    rev = "${version}";
> +    sha256 = "0ndyfh51hiqyv2yscpj6qd091w7myxxjid3a6rx8f6k233vy826q";
> +  };
> +in stdenv.mkDerivation rec {
> +  pname = "libjaylink";
> +  inherit src version;

Solved in #140901
