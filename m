From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitcoin: 0.20.1 -> 0.21.0 + allow build without wallet
Date: Sat, 16 Jan 2021 15:45:23 +0000
Message-ID: <106837.rc558933756@nixpkgs.nixlore.dev>
In-Reply-To: <106837.patch.f324c9a0b616@nixpkgs.nixlore.dev>
References: <106837@nixpkgs.nixlore.dev> <106837.patch.f324c9a0b616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106837#discussion_r558933756
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/bitcoin.nix b/pkgs/applications/blockchains/bitcoin.nix
> @@ -58,6 +60,8 @@ stdenv.mkDerivation rec {
>    ] ++ optionals (!doCheck) [
>      "--disable-tests"
>      "--disable-gui-tests"
> +] ++ optionals (!withWallet) [

This looks improperly indented.
