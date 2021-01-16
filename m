From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitcoin: 0.20.1 -> 0.21.0 + allow build without wallet
Date: Sat, 16 Jan 2021 17:15:17 +0000
Message-ID: <106837.rc558968331@nixpkgs.nixlore.dev>
In-Reply-To: <106837.rc558933756@nixpkgs.nixlore.dev>
References: <106837@nixpkgs.nixlore.dev> <106837.rc558933756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106837#discussion_r558968331
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/bitcoin.nix b/pkgs/applications/blockchains/bitcoin.nix
> @@ -58,6 +60,8 @@ stdenv.mkDerivation rec {
>    ] ++ optionals (!doCheck) [
>      "--disable-tests"
>      "--disable-gui-tests"
> +] ++ optionals (!withWallet) [

Indent fixed in 672607c41f28570ea435989ac9f470e528a062ff
