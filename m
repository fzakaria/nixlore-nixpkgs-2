From: "nixbitcoin" <nixbitcoin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btcpayserver: optional altcoin support
Date: Fri, 16 Jul 2021 09:47:51 +0000
Message-ID: <130162.rc671116130@nixpkgs.nixlore.dev>
In-Reply-To: <130162.rc670763521@nixpkgs.nixlore.dev>
References: <130162@nixpkgs.nixlore.dev> <130162.rc670763521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130162#discussion_r671116130
X-GitHub-Login: nixbitcoin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/btcpayserver/default.nix b/pkgs/applications/blockchains/btcpayserver/default.nix
> @@ -1,7 +1,9 @@
>  { lib, stdenv, fetchFromGitHub, fetchurl, linkFarmFromDrvs, makeWrapper,
> -  dotnetPackages, dotnetCorePackages
> +  dotnetPackages, dotnetCorePackages, altcoinSupport ? false
>  }:
>  
> +with lib;
> +

Fixed in bf6cac3e7a94de1a5dc0da81899ec489780210a7
