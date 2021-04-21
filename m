From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyfin-mpv-shim: 1.10.4 -> 2.0.1
Date: Wed, 21 Apr 2021 03:15:56 +0000
Message-ID: <119927.rc617171765@nixpkgs.nixlore.dev>
In-Reply-To: <119927.rc616855599@nixpkgs.nixlore.dev>
References: <119927@nixpkgs.nixlore.dev> <119927.rc616855599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119927#discussion_r617171765
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/jellyfin-mpv-shim/default.nix b/pkgs/applications/video/jellyfin-mpv-shim/default.nix
> @@ -82,23 +54,20 @@ buildPythonApplication rec {
> [...]
> +    longDescription = ''
> +      Jellyfin MPV Shim is a client for the Jellyfin media server which plays media in the
> +      MPV media player. The application runs in the background and opens MPV only
> +      when media is cast to the player. The player supports most file formats, allowing you
> +      to prevent needless transcoding of your media files on the server. The player also has
> +      advanced features, such as bulk subtitle updates and launching commands on events.
> +    '';
>      license = licenses.gpl3;

```suggestion
    license = with licenses; [ /* program */ mit gpl3Only /* some shader */ gpl3Plus ];
```
