From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbxplorer: use fetch-deps instead of custom create-deps.sh
Date: Fri, 23 Dec 2022 18:46:18 +0000
Message-ID: <207450.rc1056569785@nixpkgs.nixlore.dev>
In-Reply-To: <207450.patch.4fea980bdea2@nixpkgs.nixlore.dev>
References: <207450@nixpkgs.nixlore.dev> <207450.patch.4fea980bdea2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207450#discussion_r1056569785
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/btcpayserver/update.sh b/pkgs/applications/blockchains/btcpayserver/update.sh
> @@ -9,4 +9,4 @@ echo "Updating nbxplorer"
>  echo
>  echo "Updating btcpayserver"
>  # Include Razor SDK packages in deps.nix
> -../nbxplorer/util/update-common.sh btcpayserver deps.nix '"/p:Configuration="Altcoins-Release" /p:RazorCompileOnBuild=false'

`RazorCompileOnBuild` doesn't appear to be needed, but I've only built this on linux-x64
