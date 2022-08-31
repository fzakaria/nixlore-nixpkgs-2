From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] styx: adapt to upstream derivation, fix build function
Date: Wed, 31 Aug 2022 15:46:17 +0000
Message-ID: <189123.rc959748947@nixpkgs.nixlore.dev>
In-Reply-To: <189123.rc959737861@nixpkgs.nixlore.dev>
References: <189123@nixpkgs.nixlore.dev> <189123.rc959737861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189123#discussion_r959748947
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/styx/default.nix b/pkgs/applications/misc/styx/default.nix
> @@ -15,27 +13,18 @@ stdenv.mkDerivation rec {
>  
>    server = "${caddy}/bin/caddy";
>    linkcheck = "${linkchecker}/bin/linkchecker";

server is used [here](https://github.com/styx-static/styx/blob/1d45ff744a34b09467dcd81adcab1737cb5dc357/src/styx.sh#L192)  and `linkcheck` [here](https://github.com/styx-static/styx/blob/1d45ff744a34b09467dcd81adcab1737cb5dc357/src/styx.sh#L190). Both are used in the primary `styx.sh` file.
