From: "YisuiDenghua" <YisuiDenghua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hmcl-bin: init at 3.5.3.227
Date: Sun, 02 Oct 2022 05:12:25 +0000
Message-ID: <193920.rc985179994@nixpkgs.nixlore.dev>
In-Reply-To: <193920.rc985111483@nixpkgs.nixlore.dev>
References: <193920@nixpkgs.nixlore.dev> <193920.rc985111483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193920#discussion_r985179994
X-GitHub-Login: YisuiDenghua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/hmcl-bin/default.nix b/pkgs/games/hmcl-bin/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  dontUnpack = true;
> +
> +  nativeBuildInputs = [ jdk makeWrapper file ];
> +  buildInputs = [ jdk ];
> +
> +  phases = [ "installPhase" ];
> +  installPhase = let

Fixed.
