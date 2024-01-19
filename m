From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lomiri.lomiri-sounds: init at 22.02
Date: Fri, 19 Jan 2024 18:55:12 +0000
Message-ID: <260947.rc1459560771@nixpkgs.nixlore.dev>
In-Reply-To: <260947.patch.684ba4391929@nixpkgs.nixlore.dev>
References: <260947@nixpkgs.nixlore.dev> <260947.patch.684ba4391929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260947#discussion_r1459560771
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/data/lomiri-sounds/default.nix b/pkgs/desktops/lomiri/data/lomiri-sounds/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +      --replace 'project (lomiri-sounds)' 'project (lomiri-sounds LANGUAGES NONE)'
> +  '';
> +
> +  strictDeps = true;
> +
> +  nativeBuildInputs = [
> +    cmake
> +  ];

should [validatePkgConfig](https://nixos.org/manual/nixpkgs/unstable/#pkg-config-writing-packages) be here as well?

... doesn't look like it is all that common, only included in 18 files in nixpkgs/pkgs/...
