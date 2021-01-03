From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: 1.14.1 -> 2.0.1
Date: Sun, 03 Jan 2021 12:04:08 +0000
Message-ID: <108272.rc550996817@nixpkgs.nixlore.dev>
In-Reply-To: <108272.rc550952568@nixpkgs.nixlore.dev>
References: <108272@nixpkgs.nixlore.dev> <108272.rc550952568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108272#discussion_r550996817
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/qutebrowser/default.nix b/pkgs/applications/networking/browsers/qutebrowser/default.nix
> @@ -31,14 +31,26 @@ let
> [...]
>    # the release tarballs are different from the git checkout!
> -  src = fetchurl {
> -    url = "https://github.com/qutebrowser/qutebrowser/releases/download/v${version}/${pname}-${version}.tar.gz";
> -    sha256 = "15l7jphy1qjsh6y6kd5mgkxsl6ymm9564g1yypa946jbyrgi8k2m";
> +  #src = fetchurl {
> +  #  url = "https://github.com/qutebrowser/qutebrowser/releases/download/v${version}/${pname}-${version}.tar.gz";
> +  #  sha256 = "15l7jphy1qjsh6y6kd5mgkxsl6ymm9564g1yypa946jbyrgi8k2m";
> +  #};

This is a draft PR. This is commented out because I need to temporarily use the sources from git and I will change it back to fetchurl once release tarballs exist (which means before this is merged).
