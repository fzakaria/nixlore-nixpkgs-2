From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire: 0.3.21 -> 0.3.23
Date: Wed, 03 Mar 2021 21:24:46 +0000
Message-ID: <114482.rc586796939@nixpkgs.nixlore.dev>
In-Reply-To: <114482.rc586570719@nixpkgs.nixlore.dev>
References: <114482@nixpkgs.nixlore.dev> <114482.rc586570719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114482#discussion_r586796939
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
> @@ -72,6 +73,26 @@ let
>        ./pipewire-pulse-path.patch
>        # Add flag to specify configuration directory (different from the installation directory).
>        ./pipewire-config-dir.patch
> +
> +      # Various quality of life improvements that didn't make it into 0.3.22

That's what I was thinking. I still don't really understand how the module tests should work so chances are 0.3.23 is out before that anyway. Having the patches in here in the meanwhile helps those who want to test the PR in the meanwhile though, so no harm in keeping them around until upstream gets a new version.
