From: "vsharathchandra" <vsharathchandra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/druid: init module and package
Date: Fri, 31 Mar 2023 19:32:21 +0000
Message-ID: <219942.rc1154823286@nixpkgs.nixlore.dev>
In-Reply-To: <219942.rc1139811562@nixpkgs.nixlore.dev>
References: <219942@nixpkgs.nixlore.dev> <219942.rc1139811562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219942#discussion_r1154823286
X-GitHub-Login: vsharathchandra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/druid/default.nix b/pkgs/applications/networking/cluster/druid/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +, libJars ? [ ]
> +}:
> +with lib;
> +stdenv.mkDerivation rec {
> +  pname = "apache-druid";
> +  version = "0.22.1";
> +  src = fetchurl {
> +    url = "https://dlcdn.apache.org/druid/${version}/${pname}-${version}-bin.tar.gz";

According to [docs](https://apache.org/history/mirror-history.html) ,apache has moved from mirror sites to CDN
