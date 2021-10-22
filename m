From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nzyme: init at 1.1.1
Date: Fri, 22 Oct 2021 05:04:31 +0000
Message-ID: <141480.rc734236715@nixpkgs.nixlore.dev>
In-Reply-To: <141480.rc731846826@nixpkgs.nixlore.dev>
References: <141480@nixpkgs.nixlore.dev> <141480.rc731846826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141480#discussion_r734236715
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/nzyme/default.nix b/pkgs/servers/web-apps/nzyme/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +stdenv.mkDerivation rec {
> +    pname = "nzyme";
> +    version = "1.1.1";
> +
> +    builder = ./builder.sh;
> +
> +    src = fetchurl {
> +        url = "https://assets.nzyme.org/releases/${pname}-${version}.jar";

This is my mistake. so please follow @SuperSandro2000 's suggestion.
