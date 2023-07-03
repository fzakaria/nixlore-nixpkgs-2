From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doomrunner: init at 1.7.2
Date: Mon, 03 Jul 2023 05:06:09 +0000
Message-ID: <240386.rc1250236487@nixpkgs.nixlore.dev>
In-Reply-To: <240386.patch.baf5010b3c35@nixpkgs.nixlore.dev>
References: <240386@nixpkgs.nixlore.dev> <240386.patch.baf5010b3c35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240386#discussion_r1250236487
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/doom-ports/doomrunner/default.nix b/pkgs/games/doom-ports/doomrunner/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    type = "Application";
> +    exec = "DoomRunner";
> +  };
> +
> +  meta = with lib; {
> +    description = "Graphical launcher of ZDoom and derivatives";
> +    homepage = "https://github.com/Youda008/DoomRunner/";
> +    changelog = "https://github.com/Youda008/DoomRunner/blob/${src.rev}/changelog.txt";

```suggestion
    changelog = "https://github.com/Youda008/DoomRunner/blob/${finalAttrs.src.rev}/changelog.txt";
```
