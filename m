From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.gcodepy: init at 0.1.1
Date: Sat, 04 Nov 2023 11:30:27 +0000
Message-ID: <259444.rc1382376149@nixpkgs.nixlore.dev>
In-Reply-To: <259444.patch.06c136e24b86@nixpkgs.nixlore.dev>
References: <259444@nixpkgs.nixlore.dev> <259444.patch.06c136e24b86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259444#discussion_r1382376149
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gcodepy/default.nix b/pkgs/development/python-modules/gcodepy/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [
> +    "gcodepy"
> +  ];
> +
> +  meta = with lib; {
> +    description = "gcodepy is a g-code generator for 3D printers that use Marlin Firmware.";

```suggestion
    description = "G-code generator for 3D printers that use Marlin Firmware.";
```
