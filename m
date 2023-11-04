From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tastytrade: init at 2.5.4
Date: Sat, 04 Nov 2023 16:38:27 +0000
Message-ID: <260108.rc1382427167@nixpkgs.nixlore.dev>
In-Reply-To: <260108.patch.3565cbab563f@nixpkgs.nixlore.dev>
References: <260108@nixpkgs.nixlore.dev> <260108.patch.3565cbab563f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260108#discussion_r1382427167
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tastytrade/package.nix b/pkgs/by-name/ta/tastytrade/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +    at-spi2-atk
> +    cairo
> +    cups
> +    dbus
> +    expat
> +    freetype
> +    glib
> +    glibc

```suggestion
```
I think glibc is provided by `stdenv` already.
