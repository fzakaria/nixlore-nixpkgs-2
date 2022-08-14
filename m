From: "neverupdate" <neverupdate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feather-wallet: init at 2.1.0
Date: Sun, 14 Aug 2022 23:51:43 +0000
Message-ID: <186382.rc945359536@nixpkgs.nixlore.dev>
In-Reply-To: <186382.rc945279209@nixpkgs.nixlore.dev>
References: <186382@nixpkgs.nixlore.dev> <186382.rc945279209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186382#discussion_r945359536
X-GitHub-Login: neverupdate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/feather-wallet/default.nix b/pkgs/applications/blockchains/feather-wallet/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "feather-wallet";
> +  version = "2.1.0";
> +
> +  src = fetchgit {
> +    url = "https://github.com/feather-wallet/feather.git";
> +    rev    = "${version}";

Fixed!
