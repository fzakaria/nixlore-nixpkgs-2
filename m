From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddclient: 3.9.0 -> 3.9.1
Date: Tue, 01 Jun 2021 18:17:04 +0000
Message-ID: <125232.rc643377870@nixpkgs.nixlore.dev>
In-Reply-To: <125232.patch.e44677c5f05f@nixpkgs.nixlore.dev>
References: <125232@nixpkgs.nixlore.dev> <125232.patch.e44677c5f05f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125232#discussion_r643377870
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ddclient/default.nix b/pkgs/tools/networking/ddclient/default.nix
> @@ -2,11 +2,11 @@
>  
>  perlPackages.buildPerlPackage rec {
>    pname = "ddclient";
> -  version = "3.9.0";
> +  version = "3.9.1";
>  
>    src = fetchurl {
>      url = "mirror://sourceforge/ddclient/${pname}-${version}.tar.gz";

This should fetch from GitHub instead as the tarballs on sourceforge are usually delayed. Also the homepage is https://ddclient.net/.
