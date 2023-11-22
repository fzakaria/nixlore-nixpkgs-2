From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] localsend: 1.11.1 -> 1.12.0, build from source
Date: Wed, 22 Nov 2023 14:52:50 +0000
Message-ID: <259901.rc1402186114@nixpkgs.nixlore.dev>
In-Reply-To: <259901.rc1402161766@nixpkgs.nixlore.dev>
References: <259901@nixpkgs.nixlore.dev> <259901.rc1402161766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259901#discussion_r1402186114
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/localsend/update.sh b/pkgs/applications/networking/localsend/update.sh
> @@ -1,5 +1,5 @@
>  #! /usr/bin/env nix-shell
> -#! nix-shell -I nixpkgs=./. -i bash -p curl gnused
> +#! nix-shell -I nixpkgs=./. -i bash -p curl gnused jq

It's used at line 8.
