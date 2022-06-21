From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphwar: init at 1.0.0
Date: Tue, 21 Jun 2022 01:29:43 +0000
Message-ID: <178338.rc902086215@nixpkgs.nixlore.dev>
In-Reply-To: <178338.patch.2c13f8ea9375@nixpkgs.nixlore.dev>
References: <178338@nixpkgs.nixlore.dev> <178338.patch.2c13f8ea9375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178338#discussion_r902086215
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/graphwar/default.nix b/pkgs/games/graphwar/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    rev = version;
> +    sha256 = "sha256-t3Y576dXWp2Mj6OSQN5cm9FuNBWNqKq6xxkVRbjIBgE=";
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +  buildInputs = [ jdk ];
> +
> +  buildPhase = ''

Don't forget the decoration `runHook`s.
