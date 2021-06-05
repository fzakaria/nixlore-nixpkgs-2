From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kiln: init at 0.2.1
Date: Sat, 05 Jun 2021 23:19:25 +0000
Message-ID: <125268.rc646047508@nixpkgs.nixlore.dev>
In-Reply-To: <125268.patch.40888fda3189@nixpkgs.nixlore.dev>
References: <125268@nixpkgs.nixlore.dev> <125268.patch.40888fda3189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125268#discussion_r646047508
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kiln/default.nix b/pkgs/applications/misc/kiln/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    hash = "sha256-ERDStRh5M2X2Nnvut97IhN0PjZvS9ePMEscsLCiXWiI=";
> +  };
> +
> +  nativeBuildInputs = [ scdoc ];
> +
> +  vendorSha256 = "sha256-bMpzebwbVHAbBtw0uuGyWd4wnM9z6tlsEQN4S/iucgk=";
> +
> +  doBuild = false;

Please do not use the upstreams makefile logic but nixpkgs buildGoModule logic to compile.
