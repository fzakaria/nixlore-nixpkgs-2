From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpxlab: fix localization
Date: Sun, 30 May 2021 01:59:55 +0000
Message-ID: <124012.rc642005874@nixpkgs.nixlore.dev>
In-Reply-To: <124012.patch.87c98dcdfc17@nixpkgs.nixlore.dev>
References: <124012@nixpkgs.nixlore.dev> <124012.patch.87c98dcdfc17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124012#discussion_r642005874
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gpxlab/default.nix b/pkgs/applications/misc/gpxlab/default.nix
> @@ -24,16 +31,14 @@ mkDerivation rec {
> [...]
>      longDescription = ''
>        GPXLab is an application to display and manage GPS tracks
>        previously recorded with a GPS tracker.
>      '';
> -    license = licenses.gpl3;
> +    license = licenses.gpl3Only;
>      maintainers = with maintainers; [ sikmir ];
>      platforms = with platforms; linux ++ darwin;

```suggestion
    platforms = platforms.unix;
```
