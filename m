From: "ursi" <ursi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hexgui: init at unstable-2022-5-30
Date: Wed, 16 Nov 2022 22:35:18 +0000
Message-ID: <200737.rc1024573307@nixpkgs.nixlore.dev>
In-Reply-To: <200737.rc1024441194@nixpkgs.nixlore.dev>
References: <200737@nixpkgs.nixlore.dev> <200737.rc1024441194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200737#discussion_r1024573307
X-GitHub-Login: ursi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/hexgui/default.nix b/pkgs/games/hexgui/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "selinger";
> +    repo = "hexgui";
> +    rev = "d94ce1d35a22dad28d3e7def4d28e6bebd54da9d";
> +    hash = "sha256-1MroFH2JSEZHFigcsw1+xyHJWEnHTvHmRPVirUgwM6I=";
> +  };
> +
> +  nativeBuildInputs = [ ant jdk makeWrapper ];

I just copied this https://nixos.org/manual/nixpkgs/stable/#sec-language-java
