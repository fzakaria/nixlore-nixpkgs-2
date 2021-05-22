From: "NomisIV" <NomisIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdfonts-patcher: init at v2.1.0
Date: Sat, 22 May 2021 22:53:56 +0000
Message-ID: <124042.rc637459621@nixpkgs.nixlore.dev>
In-Reply-To: <124042.rc637452366@nixpkgs.nixlore.dev>
References: <124042@nixpkgs.nixlore.dev> <124042.rc637452366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124042#discussion_r637459621
X-GitHub-Login: NomisIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/nerdfonts-patcher/default.nix b/pkgs/data/fonts/nerdfonts-patcher/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    python3
> +    fontforge
> +  ];
> +
> +  buildPhase = ''

That's a great idea, since the name of the package would suggest that, although ad-hoc patching would go against nixos declarative approach.
I could maybe focus on packaging the patcher, (and name the output store path accordingly), and then somehow integrate font patching into it?
