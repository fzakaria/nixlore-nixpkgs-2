From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nitter: use nix-update in update script
Date: Mon, 28 Nov 2022 01:18:08 +0000
Message-ID: <203372.rc1033050171@nixpkgs.nixlore.dev>
In-Reply-To: <203372.patch.be1187e30f67@nixpkgs.nixlore.dev>
References: <203372@nixpkgs.nixlore.dev> <203372.patch.be1187e30f67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203372#discussion_r1033050171
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nitter/update.sh b/pkgs/servers/nitter/update.sh
> @@ -1,5 +1,5 @@
>  #!/usr/bin/env nix-shell
> -#!nix-shell -i bash -p common-updater-scripts curl jq nix nix-prefetch-git patchutils
> +#!nix-shell -i bash -p curl nix nix-update patchutils

jq is still used
```suggestion
#!nix-shell -i bash -p curl jq nix nix-update patchutils
```
