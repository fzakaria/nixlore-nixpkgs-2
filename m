From: "Garmelon" <Garmelon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godot_4: provide better version information
Date: Wed, 15 Feb 2023 01:26:53 +0000
Message-ID: <215829.rc1106554204@nixpkgs.nixlore.dev>
In-Reply-To: <215829.rc1106408340@nixpkgs.nixlore.dev>
References: <215829@nixpkgs.nixlore.dev> <215829.rc1106408340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215829#discussion_r1106554204
X-GitHub-Login: Garmelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/4/default.nix b/pkgs/development/tools/godot/4/default.nix
> @@ -86,6 +87,33 @@ stdenv.mkDerivation rec {
> [...]
>  
> +  # Usually the version status is set to "stable". However, for betas and rcs,
> +  # this is set to "beta"/"rc" plus the number of the beta/rc release.
> +  #
> +  # Once Godot 4 is released, this no longer has to be specified manually.
> +  #
> +  # See also 'godot/methods.py', and 'status' in
> +  # https://docs.godotengine.org/en/latest/classes/class_engine.html#class-engine-method-get-version-info

I put the comma there to separate both parts more than usual, to prevent people confusing/combining the two. Guess that didn't work out ^^
