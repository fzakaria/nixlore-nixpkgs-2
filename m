From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c64-debugger: init at 0.64.58.6
Date: Tue, 14 Feb 2023 01:34:00 +0000
Message-ID: <216123.rc1105197276@nixpkgs.nixlore.dev>
In-Reply-To: <216123.patch.a80aad7a10c3@nixpkgs.nixlore.dev>
References: <216123@nixpkgs.nixlore.dev> <216123.patch.a80aad7a10c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216123#discussion_r1105197276
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/c64-debugger/default.nix b/pkgs/applications/emulators/c64-debugger/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +  buildInputs = [
> +    alsa-lib
> +    gtk3
> +    libGL
> +    libGLU
> +    pkg-config
> +    xorg.libX11
> +    xorg.xcbutil

```suggestion
    libX11
    xcbutil
```

Xorg indirection was being deprecated a short time ago.
