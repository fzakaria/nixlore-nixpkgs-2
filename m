From: "etircopyh" <etircopyh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire: 0.3.21 -> 0.3.23
Date: Thu, 04 Mar 2021 19:55:59 +0000
Message-ID: <114482.rc587777168@nixpkgs.nixlore.dev>
In-Reply-To: <114482.rc586570719@nixpkgs.nixlore.dev>
References: <114482@nixpkgs.nixlore.dev> <114482.rc586570719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114482#discussion_r587777168
X-GitHub-Login: etircopyh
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

Ideal option would be for users to be able to choose which session manager they want to use. Of course pipewire-media-session would be default. But for this to work we should wait for a new WirePlumber release, as 0.3.0 is more than half an year old.
