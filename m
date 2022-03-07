From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weylus: build from source and fix desktop shortcut
Date: Mon, 07 Mar 2022 16:29:29 +0000
Message-ID: <161052.rc820879827@nixpkgs.nixlore.dev>
In-Reply-To: <161052.patch.72902b24f43c@nixpkgs.nixlore.dev>
References: <161052@nixpkgs.nixlore.dev> <161052.patch.72902b24f43c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161052#discussion_r820879827
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/weylus/default.nix b/pkgs/applications/graphics/weylus/default.nix
> @@ -1,71 +1,77 @@
> [...]
> -    dbus
> -    libdrm
> -    fontconfig
> +    ffmpeg
> +    x264
>      libva
> +  ] ++ lib.optionals stdenv.isLinux [
> +    dbus

```suggestion
  ] ++ lib.optionals stdenv.isLinux [
    dbus
    libva
```
