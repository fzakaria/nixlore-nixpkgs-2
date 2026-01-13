From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Tue, 13 Jan 2026 16:44:26 +0000
Message-ID: <216245.rc2687226676@nixpkgs.nixlore.dev>
In-Reply-To: <216245.patch.6f3c7db34650@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.patch.6f3c7db34650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r2687226676
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linux-enable-ir-emitter/package.nix b/pkgs/by-name/li/linux-enable-ir-emitter/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  buildInputs = [
> +    argparse
> +    gtk3
> +    spdlog
> +    usbutils
> +    yaml-cpp
> +    (opencv.override { enableGtk3 = true; })

Oh this can be changed to `opencv4Full` right?
