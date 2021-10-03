From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] added Kodi elementum plugin(binary)
Date: Sun, 03 Oct 2021 20:47:20 +0000
Message-ID: <140386.rc720894095@nixpkgs.nixlore.dev>
In-Reply-To: <140386.patch.1b3f31f56ed1@nixpkgs.nixlore.dev>
References: <140386@nixpkgs.nixlore.dev> <140386.patch.1b3f31f56ed1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140386#discussion_r720894095
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi-packages/elementum/default.nix b/pkgs/applications/video/kodi-packages/elementum/default.nix
> @@ -24,38 +23,31 @@ buildKodiAddon rec {
> [...]
> -  ];
> -
>    meta = with lib; {
>      homepage = "https://elementumorg.github.io/";
>      description = "Elementum addon is an addon for Kodi, that manages your virtual library, syncs with your Trakt account .";
>      license = licenses.gpl2;
> -    maintainers = teams.kodi.members;
> +    maintainers = almostnobody;

```suggestion
    maintainers = [ almostnobody ];
```
