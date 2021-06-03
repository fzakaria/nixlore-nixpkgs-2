From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddclient: update source & homepage
Date: Thu, 03 Jun 2021 14:44:19 +0000
Message-ID: <125273.rc644856159@nixpkgs.nixlore.dev>
In-Reply-To: <125273.rc644375131@nixpkgs.nixlore.dev>
References: <125273@nixpkgs.nixlore.dev> <125273.rc644375131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125273#discussion_r644856159
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ddclient/default.nix b/pkgs/tools/networking/ddclient/default.nix
> @@ -5,7 +5,7 @@ perlPackages.buildPerlPackage rec {
>    version = "3.9.1";
>  
>    src = fetchurl {
> -    url = "mirror://sourceforge/ddclient/${pname}-${version}.tar.gz";
> +    url = "https://github.com/ddclient/${pname}/archive/refs/tags/v${version}.tar.gz";

Yes, it should.
