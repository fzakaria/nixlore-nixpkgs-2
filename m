From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plex-mpv-shim: add shader packs
Date: Thu, 25 May 2023 19:26:11 +0000
Message-ID: <231563.rc1205925633@nixpkgs.nixlore.dev>
In-Reply-To: <231563.patch.de45084228e0@nixpkgs.nixlore.dev>
References: <231563@nixpkgs.nixlore.dev> <231563.patch.de45084228e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231563#discussion_r1205925633
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv-shim-default-shaders/default.nix b/pkgs/applications/video/mpv-shim-default-shaders/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  meta = with lib; {
> +    homepage = "https://github.com/iwalton3/default-shader-pack";
> +    description = "Preconfigured set of MPV shaders and configurations for MPV Shim media clients.";
> +    license = with licenses; [
> +      gpl3Plus
> +      mit
> +      unlicense
> +    ];

```suggestion
    license = with licenses; [ gpl3Plus mit unlicense ];
```
