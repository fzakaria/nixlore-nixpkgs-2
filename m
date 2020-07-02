From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nxpmicro-mfgtools: init at 1.3.191
Date: Thu, 02 Jul 2020 06:11:53 +0000
Message-ID: <91634.rc448769599@nixpkgs.nixlore.dev>
In-Reply-To: <91634.r441375099@nixpkgs.nixlore.dev>
References: <91634@nixpkgs.nixlore.dev> <91634.r441375099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91634#discussion_r448769599
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/nxpmicro-mfgtools/default.nix b/pkgs/applications/science/electronics/nxpmicro-mfgtools/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +      One of the main purposes is to upload images to I.MX SoC's using at least
> +      their boot ROM.
> +
> +      With time, the need for an update utility portable to Linux and Windows
> +      increased. UUU has the same usage on both Windows and Linux. It means the same
> +      script works on both OS.
> +    '';
> +    homepage = https://github.com/NXPmicro/mfgtools;

Unquoted URLs are deprecated:

```suggestion
    homepage = "https://github.com/NXPmicro/mfgtools";
```
