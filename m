From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages: add meta.mainProgram to many packages
Date: Mon, 06 Jun 2022 22:34:23 +0000
Message-ID: <172413.rc890620075@nixpkgs.nixlore.dev>
In-Reply-To: <172413.rc890346359@nixpkgs.nixlore.dev>
References: <172413@nixpkgs.nixlore.dev> <172413.rc890346359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172413#discussion_r890620075
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -5124,6 +5165,7 @@ let
>      meta = {
>        description = "Hexadecimal Dumper";
>        maintainers = with maintainers; [ AndersonTorres ];
> +      mainProgram = "hexdump";

Ah ofc not, thx :)
