From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mujoco: init at 2.1.1
Date: Sat, 11 Jun 2022 12:39:43 +0000
Message-ID: <162670.rc895020935@nixpkgs.nixlore.dev>
In-Reply-To: <162670.patch.151b42ee0a68@nixpkgs.nixlore.dev>
References: <162670@nixpkgs.nixlore.dev> <162670.patch.151b42ee0a68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162670#discussion_r895020935
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mujoco/default.nix b/pkgs/development/libraries/mujoco/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  # Techincally `libOSMesa.so.6` is not satsified, but it seems to work anyway
> +  autoPatchelfIgnoreMissingDeps = true;
> +
> +  buildInputs = [
> +    libGLU.dev
> +    mesa
> +    libX11
> +    mesa_drivers.osmesa

Use `mesa.drivers.osmesa` instead.
