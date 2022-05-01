From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser-bundle-bin: Clean up tor-browser wrapper test
Date: Sun, 01 May 2022 22:11:23 +0000
Message-ID: <171167.rc862527482@nixpkgs.nixlore.dev>
In-Reply-To: <171167.patch.156bbaa4601c@nixpkgs.nixlore.dev>
References: <171167@nixpkgs.nixlore.dev> <171167.patch.156bbaa4601c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171167#discussion_r862527482
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix b/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
> @@ -409,9 +409,9 @@ stdenv.mkDerivation rec {
> [...]
>  
>      echo "Checking tor-browser wrapper ..."
> -    DISPLAY="" MOZ_ENABLE_WAYLAND="" WAYLAND_DISPLAY="" XAUTHORITY="" \
> -      XCURSOR_PATH="" XDG_RUNTIME_DIR="" XDG_SESSION_TYPE="" \
> -      DBUS_SESSION_BUS_ADDRESS="" TBB_HOME=$(mktemp -d) \
> +    DISPLAY= MOZ_ENABLE_WAYLAND= WAYLAND_DISPLAY= XAUTHORITY= \
> +      XCURSOR_PATH= XDG_RUNTIME_DIR= XDG_SESSION_TYPE= \
> +      DBUS_SESSION_BUS_ADDRESS= TBB_HOME=$(mktemp -d) \

i meant like this

```suggestion
      TBB_HOME=$(mktemp -d) \
```
