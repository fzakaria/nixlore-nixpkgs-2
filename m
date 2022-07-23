From: "virchau13" <virchau13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xp-pen-deco-01-v2-driver: init at 3.2.3.220323-1
Date: Sat, 23 Jul 2022 12:56:12 +0000
Message-ID: <182218.rc928120749@nixpkgs.nixlore.dev>
In-Reply-To: <182218.rc928109390@nixpkgs.nixlore.dev>
References: <182218@nixpkgs.nixlore.dev> <182218.rc928109390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182218#discussion_r928120749
X-GitHub-Login: virchau13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1021,6 +1021,7 @@ mapAliases ({
>    pdf2htmlEx = throw "pdf2htmlEx has been removed from nixpkgs, as it was unmaintained"; # Added 2020-11-03
>    pdfmod = throw "pdfmod has been removed"; # Added 2022-01-15
>    pdfread = throw "pdfread has been remove because it is unmaintained for years and the sources are no longer available"; # Added 2021-07-22
> +  pentablet-driver = throw "pentablet-driver has been renamed to xp-pen-g430-driver"; # Added 2022-06-23

Wait, so should I make this and `xp-pen-g430` both throw, or this and `xp-pen-g430` both be aliases?

(I personally believe it should be preferred to make it a throw, since it's a simple search-and-replace in the configuration, and there doesn't appear to be any 'warn' option)
