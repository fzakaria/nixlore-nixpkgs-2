From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flashprint: init at 5.7.1
Date: Mon, 11 Sep 2023 02:24:41 +0000
Message-ID: <254428.rc1320931718@nixpkgs.nixlore.dev>
In-Reply-To: <254428.patch.d453259932c0@nixpkgs.nixlore.dev>
References: <254428@nixpkgs.nixlore.dev> <254428.patch.d453259932c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254428#discussion_r1320931718
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/flashprint/default.nix b/pkgs/applications/misc/flashprint/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +let
> +  pname = "flashprint";
> +  version = "5.7.1";
> +  sha256 = "sha256-kxvqEgXlKQlfzlCqKb5o3hvop82vDsJmQDK9XOCq61g=";
> +  url = "http://www.ishare3d.com/3dapp/public/FlashPrint-5/FlashPrint/flashprint5_${version}_amd64.deb";
> +
> +in stdenv.mkDerivation {

1. Why such factorization?
2. Why such smashed code?
