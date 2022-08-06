From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpanel: init at 1.0.alpha1
Date: Sat, 06 Aug 2022 17:36:05 +0000
Message-ID: <185416.rc939554520@nixpkgs.nixlore.dev>
In-Reply-To: <185416.patch.9d0fd85b52d5@nixpkgs.nixlore.dev>
References: <185416@nixpkgs.nixlore.dev> <185416.patch.9d0fd85b52d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185416#discussion_r939554520
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpanel/default.nix b/pkgs/development/libraries/libpanel/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    rev = version;
> +    hash = "sha256-jN+NIJxvrAtuH8DN/pdWEmy+/BfXR7Cw2X/MBbLlT/s=";
> +  };
> +
> +  nativeBuildInputs = [
> +    # cmake
> +    pkg-config
> +    glib

This probably should be in `buildInputs`.
