From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] barman: 2.12 -> 2.15
Date: Mon, 18 Oct 2021 19:32:07 +0000
Message-ID: <142098.rc731252718@nixpkgs.nixlore.dev>
In-Reply-To: <142098.patch.08d0011f0b3c@nixpkgs.nixlore.dev>
References: <142098@nixpkgs.nixlore.dev> <142098.patch.08d0011f0b3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142098#discussion_r731252718
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/barman/default.nix b/pkgs/tools/misc/barman/default.nix
> @@ -1,29 +1,50 @@
> [...]
>    meta = with lib; {
> -    homepage = "https://www.2ndquadrant.com/en/resources/barman/";
> -    description = "Backup and Disaster Recovery Manager for PostgreSQL";
> +    homepage = "https://www.pgbarman.org/";
> +    description = "Backup and Recovery Manager for PostgreSQL";
>      maintainers = with maintainers; [ freezeboy ];
> -    license = licenses.gpl2;
> +    license = licenses.gpl3;

Plus or Only?
