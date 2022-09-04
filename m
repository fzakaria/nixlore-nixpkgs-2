From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raylib: 4.0.0 -> 4.2.0
Date: Sun, 04 Sep 2022 17:57:48 +0000
Message-ID: <187924.rc962348851@nixpkgs.nixlore.dev>
In-Reply-To: <187924.patch.ba76dba80102@nixpkgs.nixlore.dev>
References: <187924@nixpkgs.nixlore.dev> <187924.patch.ba76dba80102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187924#discussion_r962348851
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/raylib/default.nix b/pkgs/development/libraries/raylib/default.nix
> @@ -24,10 +24,21 @@ stdenv.mkDerivation rec {
>    ] ++ lib.optional alsaSupport alsa-lib
>      ++ lib.optional pulseSupport libpulseaudio;
>  
> +  patches = [
> +    # fixes glfw compile error;
> +    # remove with next raylib version or when glfw 3.4.0 is released.

```suggestion
    # remove with next raylib version > 4.2.0 or when glfw 3.4.0 is released.
```
