From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mercurial_4: remove
Date: Mon, 18 Oct 2021 17:54:26 +0000
Message-ID: <142102.rc731178301@nixpkgs.nixlore.dev>
In-Reply-To: <142102.patch.f824d27f664c@nixpkgs.nixlore.dev>
References: <142102@nixpkgs.nixlore.dev> <142102.patch.f824d27f664c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142102#discussion_r731178301
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -548,6 +548,7 @@ mapAliases ({
>    mopidy-local-sqlite = throw "mopidy-local-sqlite has been removed as it's unmaintained. Its functionality has been merged into the mopidy-local extension."; # added 2020-10-18
>    mysql-client = hiPrio mariadb.client;
>    memtest86 = memtest86plus; # added 2019-05-08
> +  mercurial_4 = mercurial; # added 2021-10-18

Does this alias makes sense? The current version of mercurial is 5.x. I think it is better to throw here instead (to make it clear that `mercurial_4` is no more).
