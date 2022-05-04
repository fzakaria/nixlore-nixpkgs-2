From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transgui: patch to circumvent v3 rpc issue
Date: Wed, 04 May 2022 18:59:33 +0000
Message-ID: <103909.rc865170339@nixpkgs.nixlore.dev>
In-Reply-To: <103909.patch.c0de15d581c9@nixpkgs.nixlore.dev>
References: <103909@nixpkgs.nixlore.dev> <103909.patch.c0de15d581c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103909#discussion_r865170339
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/transgui/default.nix b/pkgs/applications/networking/p2p/transgui/default.nix
> @@ -1,30 +1,38 @@
> [...]
> +  ];
> +
>    nativeBuildInputs = [ pkg-config unzip ];
> -  buildInputs = [
> -    fpc lazarus stdenv.cc
> -    libX11 glib gtk2 gdk-pixbuf pango atk cairo openssl
> +  buildInputs = [ fpc lazarus stdenv.cc libX11 glib gtk2 gdk-pixbuf
> +    pango atk cairo openssl

```suggestion
  buildInputs = [
    fpc lazarus stdenv.cc libX11 glib gtk2 gdk-pixbuf
    pango atk cairo openssl
```
