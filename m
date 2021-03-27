From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gb-backup: init at 2021-03-06
Date: Sat, 27 Mar 2021 00:04:25 +0000
Message-ID: <117737.rc602637840@nixpkgs.nixlore.dev>
In-Reply-To: <117737.patch.af57dd5747e1@nixpkgs.nixlore.dev>
References: <117737@nixpkgs.nixlore.dev> <117737.patch.af57dd5747e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117737#discussion_r602637840
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/gamerbackup/default.nix b/pkgs/tools/backup/gamerbackup/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Gamer Backup, a super opinionated cloud backup system";
> +    license = licenses.agpl3Only;
> +    maintainers = with maintainers; [ babbaj ];
> +    platforms = platforms.linux;
> +  };
> +}

Missing final new line. You should configure your editor to add that automatically.
