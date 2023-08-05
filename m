From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Init Blackmagic Decklink driver at 12.5
Date: Sat, 05 Aug 2023 10:39:27 +0000
Message-ID: <247042.rc1285018955@nixpkgs.nixlore.dev>
In-Reply-To: <247042.patch.9a1b7da56973@nixpkgs.nixlore.dev>
References: <247042@nixpkgs.nixlore.dev> <247042.patch.9a1b7da56973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247042#discussion_r1285018955
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/blackmagic-desktop-video/default.nix b/pkgs/tools/video/blackmagic-desktop-video/default.nix
> @@ -0,0 +1,118 @@
> [...]
> +  # i know this is ugly, but it's the cleanest way i found to tell the DesktopVideoHelper where to find its own library
> +  appendRunpaths = [ "$ORIGIN/../lib" ];
> +
> +  meta = with lib; {
> +    homepage = "https://www.blackmagicdesign.com/support/family/capture-and-playback";
> +    maintainers = [ maintainers.hexchen ];
> +    license = licenses.unfree;
> +    description = "Supporting applications for Blackmagic Decklink. Doesn't include the desktop applications, only the helper required to make the driver work.";

```suggestion
    description = "Supporting applications for Blackmagic Decklink. Doesn't include the desktop applications, only the helper required to make the driver work";
```
just a nitpick
