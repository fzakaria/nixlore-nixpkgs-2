From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlauncher: remove
Date: Tue, 18 Jan 2022 19:44:04 +0000
Message-ID: <155504.rc787095165@nixpkgs.nixlore.dev>
In-Reply-To: <155504.patch.1d1dc7798ded@nixpkgs.nixlore.dev>
References: <155504@nixpkgs.nixlore.dev> <155504.patch.1d1dc7798ded@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155504#discussion_r787095165
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -782,6 +782,7 @@ mapAliases ({
>    pgtap = postgresqlPackages.pgtap;
>    plv8 = postgresqlPackages.plv8;
>    timescaledb = postgresqlPackages.timescaledb;
> +  tlauncher = throw "tlauncher has been removed because there questionable practises around illegal versions of Minecraft";

I would consider leaving specifics out. How about "tlauncher has been removed because there questionable practices and legality concerns"
