From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] distrho: 2020-07-14 -> 2021-03-15
Date: Fri, 09 Apr 2021 20:55:04 +0000
Message-ID: <118928.rc610899834@nixpkgs.nixlore.dev>
In-Reply-To: <118928.patch.41eb9d6a8554@nixpkgs.nixlore.dev>
References: <118928@nixpkgs.nixlore.dev> <118928.patch.41eb9d6a8554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118928#discussion_r610899834
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/distrho/default.nix b/pkgs/applications/audio/distrho/default.nix
> @@ -1,38 +1,55 @@
> [...]
> +      libXcursor
> +      libXext
> +      libXinerama
> +      libXrandr
> +      libXrender
> +      libgcc
> +      libglvnd
> +      libsecret

This formatting is wrong. There should be 2 spaces.
