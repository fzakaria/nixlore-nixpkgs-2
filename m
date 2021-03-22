From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-subtitles: init at 1.7.2
Date: Mon, 22 Mar 2021 01:31:48 +0000
Message-ID: <95098.rc598376102@nixpkgs.nixlore.dev>
In-Reply-To: <95098.patch.6d693982a76d@nixpkgs.nixlore.dev>
References: <95098@nixpkgs.nixlore.dev> <95098.patch.6d693982a76d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95098#discussion_r598376102
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/gnome-subtitles/default.nix b/pkgs/applications/video/gnome-subtitles/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +  nativeBuildInputs = [
> +    wrapGAppsHook
> +    gtk-doc
> +    autoreconfHook
> +    mono
> +    intltool
> +    itstool
> +    pkgconfig

```suggestion
    pkg-config
```
