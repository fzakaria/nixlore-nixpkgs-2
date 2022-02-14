From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] febio-studio: init at 1.6.1
Date: Mon, 14 Feb 2022 19:25:41 +0000
Message-ID: <159212.rc806169122@nixpkgs.nixlore.dev>
In-Reply-To: <159212.patch.4e60a4823b67@nixpkgs.nixlore.dev>
References: <159212@nixpkgs.nixlore.dev> <159212.patch.4e60a4823b67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159212#discussion_r806169122
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/febio-studio/default.nix b/pkgs/applications/science/biology/febio-studio/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  cmakeFlags = [
> +    "-DQt_Root=${qt515.full}"
> +    "-DQt_Ver=5"
> +    "-DNOT_FIRST=On"
> +    "-DUSE_SSH=On"
> +    "-DCAD_FEATURES=Off"
> +    "-DMODEL_REPO=Off"
> +    "-DUSE_FFMPEG=Off"

why are all these things turned off? does a regular user of this program not need them?
