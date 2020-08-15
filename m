From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wal-g: 0.2.15 -> 0.2.17
Date: Sat, 15 Aug 2020 04:34:44 +0000
Message-ID: <95470.rc470936660@nixpkgs.nixlore.dev>
In-Reply-To: <95470.patch.91cce8b6ad73@nixpkgs.nixlore.dev>
References: <95470@nixpkgs.nixlore.dev> <95470.patch.91cce8b6ad73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95470#discussion_r470936660
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/wal-g/default.nix b/pkgs/tools/backup/wal-g/default.nix
> @@ -23,10 +23,10 @@ buildGoModule rec {
> [...]
> -  meta = {
> +  meta = with lib; {
>      homepage = "https://github.com/wal-g/wal-g";
> -    license = stdenv.lib.licenses.asl20;
> +    license = licenses.asl20;
>      description = "An archival restoration tool for PostgreSQL";
> -    maintainers = [ stdenv.lib.maintainers.ocharles ];
> +    maintainers = [ maintainers.ocharles maintainers.marsam ];

with maintainers; [ ... ]
