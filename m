From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] uboot: Init ubootLibretechAC, using buildUBootMesonGXL
Date: Tue, 13 Apr 2021 21:55:59 +0000
Message-ID: <119371.rc612802137@nixpkgs.nixlore.dev>
In-Reply-To: <119371.patch.e3daea01c8c0@nixpkgs.nixlore.dev>
References: <119371@nixpkgs.nixlore.dev> <119371.patch.e3daea01c8c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119371#discussion_r612802137
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/amlogic-firmware.nix b/pkgs/misc/uboot/amlogic-firmware.nix
> @@ -0,0 +1,36 @@
> [...]
> +    rm -v */aml_encrypt* */fip_create
> +    mkdir -p $out
> +    mv -t $out/ *
> +  '';
> +
> +  fixupPhase = ''
> +    echo "Fixup phase skipped..."
> +  '';

```suggestion

  dontFixup = true;
```
