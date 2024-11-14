From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quiet: init at 2.3.2
Date: Thu, 14 Nov 2024 17:38:36 +0000
Message-ID: <254839.rc1842644590@nixpkgs.nixlore.dev>
In-Reply-To: <254839.patch.923e00d5df2d@nixpkgs.nixlore.dev>
References: <254839@nixpkgs.nixlore.dev> <254839.patch.923e00d5df2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254839#discussion_r1842644590
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quiet/package.nix b/pkgs/by-name/qu/quiet/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchurl {
> +    url = "https://github.com/TryQuiet/quiet/releases/download/quiet@${version}/Quiet-${version}.AppImage";
> +    hash = "sha256-2rrm8ejuDR1yjj5qpmKLYMniuirTQEtMTd0pUGkgEhU=";
> +  };
> +
> +  extraInstallCommands = ''
> +    mv $out/bin/quiet-${version} $out/bin/${pname}
> +  '';

```suggestion
```
Done automatically.
