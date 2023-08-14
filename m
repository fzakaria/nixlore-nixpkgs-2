From: "elohmeier" <elohmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] schemacrawler: init at 16.20.4
Date: Mon, 14 Aug 2023 07:28:30 +0000
Message-ID: <247912.rc1293070921@nixpkgs.nixlore.dev>
In-Reply-To: <247912.rc1292070567@nixpkgs.nixlore.dev>
References: <247912@nixpkgs.nixlore.dev> <247912.rc1292070567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247912#discussion_r1293070921
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/schemacrawler-bin/default.nix b/pkgs/development/tools/schemacrawler-bin/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +, stdenv
> +, fetchurl
> +, unzip
> +, jre
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "schemacrawler-bin";

Done
