From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdfonts-patcher: init at v2.1.0
Date: Sun, 23 May 2021 12:45:07 +0000
Message-ID: <124042.rc637541234@nixpkgs.nixlore.dev>
In-Reply-To: <124042.rc637452366@nixpkgs.nixlore.dev>
References: <124042@nixpkgs.nixlore.dev> <124042.rc637452366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124042#discussion_r637541234
X-GitHub-Login: ck3d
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

Yes, 1. package the patcher, 2. provide a generator or wrapper derivation which can patch arbitrary font packages.
