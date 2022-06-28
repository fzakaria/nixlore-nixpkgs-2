From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] asusctl: init at 4.0.6
Date: Tue, 28 Jun 2022 15:36:13 +0000
Message-ID: <147786.rc908633906@nixpkgs.nixlore.dev>
In-Reply-To: <147786.rc859989736@nixpkgs.nixlore.dev>
References: <147786@nixpkgs.nixlore.dev> <147786.rc859989736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147786#discussion_r908633906
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/supergfxctl/default.nix b/pkgs/tools/misc/supergfxctl/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  buildInputs = [ udev ];
> +
> +  cargoHash = "sha256-qT6XRcfx9Zu0PnBxeTeqKv+PiX6tXJpJBdhSr7TjtXk=";
> +
> +  makeFlags = [ "prefix=${placeholder "out"}" ];
> +  # Use default phases since the build scripts install systemd services and udev rules too
> +  buildPhase = "buildPhase";
> +  installPhase = "installPhase";

This still needs to be fixed properly
