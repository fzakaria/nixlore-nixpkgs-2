From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-media-player: init at 1.3.1
Date: Tue, 13 Apr 2021 11:34:40 +0000
Message-ID: <119293.rc612364471@nixpkgs.nixlore.dev>
In-Reply-To: <119293.patch.c9997666d5de@nixpkgs.nixlore.dev>
References: <119293@nixpkgs.nixlore.dev> <119293.patch.c9997666d5de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119293#discussion_r612364471
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/jellyfin-media-player/default.nix b/pkgs/applications/video/jellyfin-media-player/default.nix
> @@ -0,0 +1,118 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/iwalton3/jellyfin-media-player";
> +    description = "Experimental Jellyfin Desktop Client based on Plex Media Player";
> +    license = with licenses; [
> +      gpl2Plus
> +      mit
> +    ];

```suggestion
    license = with licenses; [ gpl2Plus mit ];
```
