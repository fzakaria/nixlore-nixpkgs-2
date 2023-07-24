From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bootcommander: init at 1.17.00, libopenblt: init at 1.17.00
Date: Mon, 24 Jul 2023 00:36:31 +0000
Message-ID: <243137.rc1271609570@nixpkgs.nixlore.dev>
In-Reply-To: <243137.r1542460427@nixpkgs.nixlore.dev>
References: <243137@nixpkgs.nixlore.dev> <243137.r1542460427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243137#discussion_r1271609570
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/bootcommander/default.nix b/pkgs/development/embedded/bootcommander/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    cd $NIX_BUILD_TOP/openblt/Host/
> +    install -D BootCommander $out/bin/BootCommander
> +  '';
> +
> +  nativeBuildInputs = [ cmake libopenblt ];
> +
> +  meta = with lib; {
> +    description = "BootCommander is a CLI program for performing firmware updates on a microcontroller that runs the OpenBLT bootloader";

```suggestion
    description = "CLI program to performe firmware updates on microcontrollers that run the OpenBLT bootloader";
```
