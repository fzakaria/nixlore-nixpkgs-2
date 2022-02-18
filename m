From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] furnace: init at 0.5.6
Date: Fri, 18 Feb 2022 18:58:54 +0000
Message-ID: <158229.rc810266247@nixpkgs.nixlore.dev>
In-Reply-To: <158229.rc804500266@nixpkgs.nixlore.dev>
References: <158229@nixpkgs.nixlore.dev> <158229.rc804500266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158229#discussion_r810266247
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/furnace/default.nix b/pkgs/applications/audio/furnace/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +    owner = "tildearrow";
> +    repo = "furnace";
> +    rev = "v${version}";
> +    fetchSubmodules = true;
> +    sha256 = "sha256-8CHRrfCe/lLPH6LYpzJUqXPSAe83v0zU18ooIDLtF84=";
> +  };
> +  # SDL 2.0.18+ is needed, not packages yet
> +  # https://github.com/NixOS/nixpkgs/issues/154137

Targeting staging with merged SDL2 bump now.
