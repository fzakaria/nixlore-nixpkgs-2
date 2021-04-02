From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gb-backup: init at 2021-03-06
Date: Fri, 02 Apr 2021 16:15:34 +0000
Message-ID: <117737.rc606307394@nixpkgs.nixlore.dev>
In-Reply-To: <117737.patch.af57dd5747e1@nixpkgs.nixlore.dev>
References: <117737@nixpkgs.nixlore.dev> <117737.patch.af57dd5747e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117737#discussion_r606307394
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/gamerbackup/default.nix b/pkgs/tools/backup/gamerbackup/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  meta = with lib; {
> +    description = "Gamer Backup, a super opinionated cloud backup system";
> +    license = licenses.agpl3Only;
> +    maintainers = with maintainers; [ babbaj ];
> +    platforms = platforms.linux;
> +  };
> +}
> +

One final new line to much.

other than that LGTM
