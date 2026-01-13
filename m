From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Tue, 13 Jan 2026 16:55:47 +0000
Message-ID: <216245.rc2687271177@nixpkgs.nixlore.dev>
In-Reply-To: <216245.rc2687226676@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.rc2687226676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r2687271177
X-GitHub-Login: fufexan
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

Yes, didn't notice it there.
