From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] graalvm-ce: add graalvm17-ce
Date: Thu, 21 Oct 2021 18:44:54 +0000
Message-ID: <142388.rc733956357@nixpkgs.nixlore.dev>
In-Reply-To: <142388.patch.60e61073917c@nixpkgs.nixlore.dev>
References: <142388@nixpkgs.nixlore.dev> <142388.patch.60e61073917c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142388#discussion_r733956357
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/community-edition/update.sh b/pkgs/development/compilers/graalvm/community-edition/update.sh
> @@ -1,5 +1,5 @@
>  #!/usr/bin/env nix-shell
> -#!nix-shell -p curl -i bash coreutils nix common-updater-scripts curl jq
> +#!nix-shell -p curl -i bash coreutils nix curl jq

Missing gnused.
