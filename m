From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Fri, 21 Apr 2023 06:19:11 +0000
Message-ID: <225513.rc1173346479@nixpkgs.nixlore.dev>
In-Reply-To: <225513.rc1172379132@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev> <225513.rc1172379132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#discussion_r1173346479
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/julia-modules/extra-python-packages.nix b/pkgs/development/julia-modules/extra-python-packages.nix
> @@ -0,0 +1,22 @@
> [...]
> +}:
> +
> +# This file contains an extra mapping from Julia packages to the Python packages they depend on.
> +
> +with lib;
> +
> +rec {
> +  packageMapping = {

Sounds fair.
