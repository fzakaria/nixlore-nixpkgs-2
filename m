From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antimicro 2.3 -> antimicroX 3.0
Date: Thu, 06 Aug 2020 15:27:19 +0000
Message-ID: <91776.rc466495499@nixpkgs.nixlore.dev>
In-Reply-To: <91776.patch.1e6f11a2d0ec@nixpkgs.nixlore.dev>
References: <91776@nixpkgs.nixlore.dev> <91776.patch.1e6f11a2d0ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91776#discussion_r466495499
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -42,6 +42,7 @@ mapAliases ({
>    aircrackng = aircrack-ng; # added 2016-01-14
>    alienfx = throw "alienfx has been removed."; # added 2019-12-08
>    ammonite-repl = ammonite; # added 2017-05-02
> +  antimicro = throw "antimicro has been removed as it was broken, see antimicroX instead.";

Sorry for nitpicking, could you also add the addition date, like the other entries?
