From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] e16: init at 1.0.23
Date: Mon, 12 Apr 2021 19:13:43 +0000
Message-ID: <119259.rc611888500@nixpkgs.nixlore.dev>
In-Reply-To: <119259.patch.86c72072fd7f@nixpkgs.nixlore.dev>
References: <119259@nixpkgs.nixlore.dev> <119259.patch.86c72072fd7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119259#discussion_r611888500
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/e16/default.nix b/pkgs/applications/window-managers/e16/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    libXfixes
> +    libXft
> +    libXinerama
> +    libXrandr
> +    libpulseaudio
> +    libsndfile
> +    pango
> +    perl

You are sure perl is not run at build time?
