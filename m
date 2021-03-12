From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lilypond-unstable: drop because lilypond is newer and it does not build
Date: Fri, 12 Mar 2021 07:36:41 +0000
Message-ID: <115998.rc592964521@nixpkgs.nixlore.dev>
In-Reply-To: <115998.patch.389c7cf0a82d@nixpkgs.nixlore.dev>
References: <115998@nixpkgs.nixlore.dev> <115998.patch.389c7cf0a82d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115998#discussion_r592964521
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -357,6 +357,7 @@ mapAliases ({
>    libsexy = throw "libsexy has been removed from nixpkgs, as it's abandoned and no package needed it."; # 2019-12-10
>    libstdcxxHook = throw "libstdcxx hook has been removed because cc-wrapper is now directly aware of the c++ standard library intended to be used."; # 2020-06-22
>    libqmatrixclient = throw "libqmatrixclient was renamed to libquotient"; # added 2020-04-09
> +  lilypond-unstable = lilypond; # added 2021-03-11

For backwards compat?
