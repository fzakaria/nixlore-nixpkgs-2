From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] factorio: add update script
Date: Sun, 29 Nov 2020 02:00:20 +0000
Message-ID: <105296.rc532130421@nixpkgs.nixlore.dev>
In-Reply-To: <105296.rc532125278@nixpkgs.nixlore.dev>
References: <105296@nixpkgs.nixlore.dev> <105296.rc532125278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105296#discussion_r532130421
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/factorio/versions.json b/pkgs/games/factorio/versions.json
> @@ -0,0 +1,58 @@
> [...]
> +        "sha256": "0r0lplns8nxna2viv8qyx9mp4cckdvx6k20w2g2fwnj3jjmf3nc1",
> +        "tarDirectory": "x64",
> +        "url": "https://factorio.com/get-download/1.0.0/headless/linux64",
> +        "version": "1.0.0"
> +      }
> +    }
> +  }
> +}

Fixed the script to add a trailing newline.
