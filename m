From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Revert "google-play-music-desktop-player: drop"
Date: Thu, 11 Mar 2021 11:27:33 +0000
Message-ID: <115907.rc592282095@nixpkgs.nixlore.dev>
In-Reply-To: <115907.patch.5c4410952a26@nixpkgs.nixlore.dev>
References: <115907@nixpkgs.nixlore.dev> <115907.patch.5c4410952a26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115907#discussion_r592282095
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/google-play-music-desktop-player/default.nix b/pkgs/applications/audio/google-play-music-desktop-player/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +    wrapProgram $out/bin/google-play-music-desktop-player \
> +      --prefix LD_LIBRARY_PATH : "$out/share/google-play-music-desktop-player" \
> +      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath deps}"
> +  '';
> +
> +  meta = {
> +    homepage = "https://www.googleplaymusicdesktopplayer.com/";
> +    description = "A beautiful cross platform Desktop Player for Google Play Music";

```suggestion
    description = "A beautiful cross platform Desktop Player for Google Play Music and YouTube Music";
```
