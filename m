From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pika: init at 0.0.12
Date: Fri, 01 Jul 2022 03:59:08 +0000
Message-ID: <179763.rc911596223@nixpkgs.nixlore.dev>
In-Reply-To: <179763.r1025691865@nixpkgs.nixlore.dev>
References: <179763@nixpkgs.nixlore.dev> <179763.r1025691865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179763#discussion_r911596223
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pika/default.nix b/pkgs/tools/misc/pika/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "pika";
> +  version = "0.0.12";
> +
> +  src = fetchurl {
> +    url = "https://github.com/superhighfives/${pname}/releases/download/${version}/Pika-${version}.dmg";

Can it be build from sources?
