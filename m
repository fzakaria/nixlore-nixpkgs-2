From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doomrunner: init at 1.7.2
Date: Fri, 30 Jun 2023 17:32:07 +0000
Message-ID: <240386.rc1248117549@nixpkgs.nixlore.dev>
In-Reply-To: <240386@nixpkgs.nixlore.dev>
References: <240386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240386#discussion_r1248117549
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/doom-ports/DoomRunner/default.nix b/pkgs/games/doom-ports/DoomRunner/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    hash = "sha256-a+f1L7WKdSwMlmXvvIkN+CPvW7Wh0gr4WuXsYKotfPE=";
> +  };
> +
> +  # todo: Change this out if upstream or Flatpak has a new icon file
> +  icon = fetchurl {
> +    url = "https://raw.githubusercontent.com/mbugni/DoomRunnerFlatpak/main/DoomRunner.128.png";
> +    name = "DoomRunner.128.png";
> +    sha256 = "sha256-Lcsduut+yPHMt9UfFGNeNssWzxWiD6DLI37I4WxXoEM=";

```suggestion
    hash = "sha256-Lcsduut+yPHMt9UfFGNeNssWzxWiD6DLI37I4WxXoEM=";
```
