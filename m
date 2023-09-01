From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tango-controls: init at 9.4.2
Date: Fri, 01 Sep 2023 02:29:41 +0000
Message-ID: <247936.rc1312468891@nixpkgs.nixlore.dev>
In-Reply-To: <247936.patch.097f62ba0881@nixpkgs.nixlore.dev>
References: <247936@nixpkgs.nixlore.dev> <247936.patch.097f62ba0881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247936#discussion_r1312468891
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/tango-controls/default.nix b/pkgs/applications/system/tango-controls/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +, stdenv
> +, systemd
> +, zeromq
> +, zlib
> +}:
> +let
> +  # omniorb is in nixpkgs, but tango doesn't support the latest version
> +  omniorb_4_2 = stdenv.mkDerivation rec {

How about overriding?
