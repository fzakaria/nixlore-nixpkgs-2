From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flashprint: init at 5.7.1
Date: Sun, 10 Sep 2023 21:00:40 +0000
Message-ID: <254428.rc1320860508@nixpkgs.nixlore.dev>
In-Reply-To: <254428.patch.d453259932c0@nixpkgs.nixlore.dev>
References: <254428@nixpkgs.nixlore.dev> <254428.patch.d453259932c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254428#discussion_r1320860508
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/flashprint/default.nix b/pkgs/applications/misc/flashprint/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    mkdir -p $out/bin
> +    mv etc usr/* $out
> +    ln -s $out/share/FlashPrint5/FlashPrint $out/bin/flashprint
> +    sed -i "/^Exec=/ c Exec=$out/bin/flashprint" $out/share/applications/FlashPrint5.desktop
> +  '';
> +
> +  meta = with lib; {
> +    description = "Slicer for the FlashForge 3D printers.";

```suggestion
    description = "Slicer for the FlashForge 3D printers";
```
