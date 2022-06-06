From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages: add meta.mainProgram to many packages
Date: Mon, 06 Jun 2022 19:12:20 +0000
Message-ID: <172413.rc890463937@nixpkgs.nixlore.dev>
In-Reply-To: <172413.rc890346359@nixpkgs.nixlore.dev>
References: <172413@nixpkgs.nixlore.dev> <172413.rc890346359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172413#discussion_r890463937
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -5124,6 +5165,7 @@ let
>      meta = {
>        description = "Hexadecimal Dumper";
>        maintainers = with maintainers; [ AndersonTorres ];
> +      mainProgram = "hexdump";

I don't think there is a concept of conflicts for mainProgram.
