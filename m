From: "yuuyins" <yuuyins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zrythm: 1.0.0-alpha.28.1.3 -> 1.0.0-beta.4.5.62; carla: 2.5.1 -> 2.5.3
Date: Tue, 28 Feb 2023 13:40:36 +0000
Message-ID: <217424.rc1120079664@nixpkgs.nixlore.dev>
In-Reply-To: <217424.rc1119367242@nixpkgs.nixlore.dev>
References: <217424@nixpkgs.nixlore.dev> <217424.rc1119367242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217424#discussion_r1120079664
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/carla/default.nix b/pkgs/applications/audio/carla/default.nix
> @@ -1,25 +1,38 @@
> [...]
> +, liblo
> +, libpulseaudio
> +, libsndfile
> +, pkg-config
> +, python3Packages
> +, which
> +, gtk2 ? null
> +, gtk3 ? null

@minijackson do you have any opinion on this? https://github.com/NixOS/nixpkgs/pull/217424#discussion_r1117808828
