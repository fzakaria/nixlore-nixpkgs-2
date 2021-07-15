From: "nixbitcoin" <nixbitcoin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btcpayserver: optional altcoin support
Date: Thu, 15 Jul 2021 10:32:57 +0000
Message-ID: <130162.rc670341814@nixpkgs.nixlore.dev>
In-Reply-To: <130162.rc669640791@nixpkgs.nixlore.dev>
References: <130162@nixpkgs.nixlore.dev> <130162.rc669640791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130162#discussion_r670341814
X-GitHub-Login: nixbitcoin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/btcpayserver/update.sh b/pkgs/applications/blockchains/btcpayserver/update.sh
> @@ -8,4 +8,4 @@ echo "Updating nbxplorer"
>  ../nbxplorer/update.sh
>  echo
>  echo "Updating btcpayserver"
> -../nbxplorer/util/update-common.sh btcpayserver deps.nix
> +../nbxplorer/util/update-common.sh btcpayserver deps.nix '"/p:Configuration="Altcoins-Release" /p:RazorCompileOnBuild=false"'

Needed, see https://github.com/NixOS/nixpkgs/pull/130162/commits/d17ebc3252fa522ee9e52e61b29501c5f231c32e
