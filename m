From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] banana-accounting: init at 10.0.12
Date: Sun, 26 Jun 2022 12:00:24 +0000
Message-ID: <179112.rc906803522@nixpkgs.nixlore.dev>
In-Reply-To: <179112.patch.fab54f268a8b@nixpkgs.nixlore.dev>
References: <179112@nixpkgs.nixlore.dev> <179112.patch.fab54f268a8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179112#discussion_r906803522
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/banana-accounting/default.nix b/pkgs/applications/office/banana-accounting/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  buildInputs = [
> +    cairo
> +    e2fsprogs
> +    gmp
> +    gtk3
> +    stdenv.cc.cc.lib
> +    libGL
> +    xorg.libX11

```suggestion
    libX11
```
