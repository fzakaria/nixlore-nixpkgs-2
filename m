From: "danjujan" <danjujan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pineflash: init at 0.5.4
Date: Wed, 08 Nov 2023 20:39:17 +0000
Message-ID: <243312.rc1387174774@nixpkgs.nixlore.dev>
In-Reply-To: <243312.r1721227821@nixpkgs.nixlore.dev>
References: <243312@nixpkgs.nixlore.dev> <243312.r1721227821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243312#discussion_r1387174774
X-GitHub-Login: danjujan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pineflash/default.nix b/pkgs/tools/misc/pineflash/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +    substituteInPlace src/submodules/flash.rs \
> +      --replace Command::new(\"dfu-util\") Command::new(\"${dfu-util}/bin/dfu-util\")
> +      --replace Command::new(\"blisp\") Command::new(\"${blisp}/bin/blisp\")
> +  '';
> +
> +  meta = with lib; {
> +    description = "A tool to flash ironos to the pinecil soldering iron and possibly other pine64 devices in the future";
> +    homepage = "https://github.com/River-Mochi/PineFlash";

```suggestion
    homepage = "https://github.com/Spagett1/PineFlash";
```
