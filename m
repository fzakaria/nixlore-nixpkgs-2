From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btcpayserver: optional altcoin support
Date: Wed, 14 Jul 2021 13:57:45 +0000
Message-ID: <130162.rc669640791@nixpkgs.nixlore.dev>
In-Reply-To: <130162.patch.bf6cac3e7a94@nixpkgs.nixlore.dev>
References: <130162@nixpkgs.nixlore.dev> <130162.patch.bf6cac3e7a94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130162#discussion_r669640791
X-GitHub-Login: prusnak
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

Same here - why is `RazorCompileOnBuild=false` needed?
