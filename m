From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cassandra: remove maintainer cransom
Date: Wed, 02 Dec 2020 21:23:44 +0000
Message-ID: <105711.rc534490342@nixpkgs.nixlore.dev>
In-Reply-To: <105711.patch.f6e974e701fb@nixpkgs.nixlore.dev>
References: <105711@nixpkgs.nixlore.dev> <105711.patch.f6e974e701fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105711#discussion_r534490342
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/cassandra/generic.nix b/pkgs/servers/nosql/cassandra/generic.nix
> @@ -88,6 +88,6 @@ stdenv.mkDerivation rec {
>      description = "A massively scalable open source NoSQL database";
>      platforms = platforms.unix;
>      license = licenses.asl20;
> -    maintainers = with maintainers; [ cransom ];
> +    maintainers = [];

You could have left the with maintainers in.
