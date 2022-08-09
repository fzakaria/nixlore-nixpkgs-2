From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.cinemagoer: init 2022.2.11
Date: Tue, 09 Aug 2022 16:33:37 +0000
Message-ID: <185709.rc941560722@nixpkgs.nixlore.dev>
In-Reply-To: <185709.rc941484209@nixpkgs.nixlore.dev>
References: <185709@nixpkgs.nixlore.dev> <185709.rc941484209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185709#discussion_r941560722
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -90,6 +90,7 @@ mapAliases ({
>    hdlparse = throw "hdlparse has been removed, it was using setuptools 2to3 translation feature, which has been removed in setuptools 58"; # added 2022-01-18
>    hyperkitty = throw "Please use pkgs.mailmanPackages.hyperkitty"; # added 2022-04-29
>    IMAPClient = imapclient; # added 2021-10-28
> +  imdbpy = throw "imdbpy has been renamed to cinemagoer"; # added 2022-08-08

> Nothing, I just wondered about the reasoning.

Didn't seem necessary. (A combination of: No references in nixpkgs. Upstream had moved on. Niche package. Warning was added still.)
