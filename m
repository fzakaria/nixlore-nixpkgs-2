From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Thu, 20 Apr 2023 22:50:47 +0000
Message-ID: <225513.rc1173156431@nixpkgs.nixlore.dev>
In-Reply-To: <225513.rc1172379132@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev> <225513.rc1172379132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#discussion_r1173156431
X-GitHub-Login: thomasjm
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

Yeah, I looked into this above and found there were ~20 such packages in the General registry. Agreed that handling these would be good but I'm a bit inclined to leave it out for the first pass of this PR?
