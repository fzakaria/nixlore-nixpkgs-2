From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] besttrace: init at 1.3.2
Date: Wed, 22 Dec 2021 12:03:27 +0000
Message-ID: <151567.rc773836043@nixpkgs.nixlore.dev>
In-Reply-To: <151567.rc773131295@nixpkgs.nixlore.dev>
References: <151567@nixpkgs.nixlore.dev> <151567.rc773131295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151567#discussion_r773836043
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/besttrace/default.nix b/pkgs/tools/networking/besttrace/default.nix
> @@ -0,0 +1,29 @@
> +{ lib, stdenv, fetchzip }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "besttrace";
> +  version = "1.3.2";
> +
> +  src = fetchzip {
> +    url = "https://cdn.ipip.net/17mon/besttrace4linux.zip";

it mainly depends on whether the license allows redistribution.
