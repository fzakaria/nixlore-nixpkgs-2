From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bootcommander: init at 1.17.00, libopenblt: init at 1.17.00
Date: Mon, 24 Jul 2023 00:38:23 +0000
Message-ID: <243137.rc1271610192@nixpkgs.nixlore.dev>
In-Reply-To: <243137.r1542460427@nixpkgs.nixlore.dev>
References: <243137@nixpkgs.nixlore.dev> <243137.r1542460427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243137#discussion_r1271610192
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libopenblt/default.nix b/pkgs/development/libraries/libopenblt/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    cd $NIX_BUILD_TOP/openblt/Host/Source/LibOpenBLT/
> +    install -D openblt.h $out/include/openblt.h
> +  '';
> +
> +  nativeBuildInputs = [ cmake libusb1 ];
> +
> +  meta = with lib; {
> +    description = "The OpenBLT Host Library contains an API for communicating with a microcontroller running the OpenBLT bootloader";

```suggestion
    description = "API for communicating with a microcontrollers running the OpenBLT bootloader";
```
See contributing doc, we don't repeat the package/library name
