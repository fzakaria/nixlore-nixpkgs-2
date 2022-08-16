From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sigrok: multiple updates and minor refactoring
Date: Tue, 16 Aug 2022 13:15:10 +0000
Message-ID: <186604.rc946763608@nixpkgs.nixlore.dev>
In-Reply-To: <186604.patch.bc36ea147b85@nixpkgs.nixlore.dev>
References: <186604@nixpkgs.nixlore.dev> <186604.patch.bc36ea147b85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186604#discussion_r946763608
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/libsigrok/default.nix b/pkgs/development/tools/libsigrok/default.nix
> @@ -1,32 +1,49 @@
> [...]
> -    sha256 = "14sd8xqph4kb109g073daiavpadb20fcz7ch1ipn0waz7nlly4sw";
> -  };
> +  enableParallelBuilding = true;
>  
>    nativeBuildInputs = [ doxygen pkg-config python ];
> -  buildInputs = [ libzip glib libusb1 libftdi1 check libserialport librevisa glibmm ];
> +  buildInputs = [ libzip glib libusb1 libftdi1 check libserialport librevisa
> +  glibmm hidapi ]

```suggestion
  buildInputs = [
    libzip glib libusb1 libftdi1 check libserialport librevisa
    glibmm hidapi
  ]
```
