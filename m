From: "benjaminedwardwebb" <benjaminedwardwebb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmenu-rs: add package
Date: Wed, 14 Dec 2022 05:44:04 +0000
Message-ID: <200977.rc1048037316@nixpkgs.nixlore.dev>
In-Reply-To: <200977.rc1043453150@nixpkgs.nixlore.dev>
References: <200977@nixpkgs.nixlore.dev> <200977.rc1043453150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200977#discussion_r1048037316
X-GitHub-Login: benjaminedwardwebb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dmenu-rs/default.nix b/pkgs/applications/misc/dmenu-rs/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +
> +  # As suggested in the nixpkgs manual section on building rust packages, the
> +  # derivation's Cargo.lock file is copied into the source.
> +  postPatch = ''
> +    cp ${./Cargo.lock} src/Cargo.lock
> +  '';
> +
> +  # The cargo project does not live at the repository's top-level directory.

Thanks for keeping things concise! :)
