From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deheader: init at 1.8
Date: Tue, 18 Oct 2022 15:43:48 +0000
Message-ID: <188442.rc998414130@nixpkgs.nixlore.dev>
In-Reply-To: <188442.patch.c5e6503128c1@nixpkgs.nixlore.dev>
References: <188442@nixpkgs.nixlore.dev> <188442.patch.c5e6503128c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188442#discussion_r998414130
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/deheader/default.nix b/pkgs/development/tools/misc/deheader/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +  buildInputs = [ python3 ];
> +
> +  nativeBuildInputs = [ xmlto docbook-xsl-nons ];
> +
> +  # With upstream Makefile, xmlto is called without "--skip-validation". It
> +  # makes it require a lot of dependencies, yet ultimately it fails
> +  # nevertheless in attempt to fetch something from SourceForge.

Sounds like some docbook stuff but we don't need to validate the man page IMO.
