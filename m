From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add new restic options for NixOS module
Date: Fri, 03 Jun 2022 14:24:04 +0000
Message-ID: <175965.rc888994682@nixpkgs.nixlore.dev>
In-Reply-To: <175965.rc888507786@nixpkgs.nixlore.dev>
References: <175965@nixpkgs.nixlore.dev> <175965.rc888507786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175965#discussion_r888994682
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/restic.nix b/nixos/tests/restic.nix
> @@ -1,96 +1,104 @@
> [...]
> +      echo "backupPrepareCommand"
> +    '';
>  
> -        meta = with pkgs.lib.maintainers; {
> -          maintainers = [ bbigras i077 ];
> -        };
> +    backupCleanupCommand = ''
> +      echo "backupCleanupCommand"

Done.
