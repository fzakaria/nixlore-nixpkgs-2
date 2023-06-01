From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libcs50: init at 11.0.2
Date: Thu, 01 Jun 2023 13:13:46 +0000
Message-ID: <234804.rc1213136605@nixpkgs.nixlore.dev>
In-Reply-To: <234804.patch.3c389546e505@nixpkgs.nixlore.dev>
References: <234804@nixpkgs.nixlore.dev> <234804.patch.3c389546e505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234804#discussion_r1213136605
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcs50/default.nix b/pkgs/development/libraries/libcs50/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    owner = "cs50";
> +    repo = "libcs50";
> +    rev = finalAttrs.version;
> +    hash = "sha256-A4CEU5wfwykVTDIsKZnQ8co+6RwBGYGZEZxRFzQTKBI=";
> +  };
> +
> +  installPhase = ''
> +    mkdir $out

Missing hooks.

Check this derivation as example on how to add them: https://github.com/NixOS/nixpkgs/pull/234428
