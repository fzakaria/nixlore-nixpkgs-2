From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] rt: 4.4.4 -> 5.0.1
Date: Tue, 27 Apr 2021 20:17:45 +0000
Message-ID: <120926.rc621569573@nixpkgs.nixlore.dev>
In-Reply-To: <120926.patch.2a63391534a5@nixpkgs.nixlore.dev>
References: <120926@nixpkgs.nixlore.dev> <120926.patch.2a63391534a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120926#discussion_r621569573
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/rt/default.nix b/pkgs/servers/rt/default.nix
> @@ -82,18 +136,27 @@ stdenv.mkDerivation rec {
>      "--enable-graphviz"
>      "--enable-gd"
>      "--enable-gpg"
> -    "--with-db-type=SQLite"
> +    "--enable-smime"
> +    "--with-db-type=Pg"

Does this mean that SQLite support is dropped? Does this have implications for existing installs?
