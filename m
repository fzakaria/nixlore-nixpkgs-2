From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.cassandra-driver: fix build by packaging new dependencies
Date: Mon, 19 Oct 2020 07:21:20 +0000
Message-ID: <100989.rc507524788@nixpkgs.nixlore.dev>
In-Reply-To: <100989.patch.04a96e3c8b92@nixpkgs.nixlore.dev>
References: <100989@nixpkgs.nixlore.dev> <100989.patch.04a96e3c8b92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100989#discussion_r507524788
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cassandra-driver/default.nix b/pkgs/development/python-modules/cassandra-driver/default.nix
> @@ -1,46 +1,83 @@
> [...]
> +    "test_connection_initialization"
> +  ];
>  
>    meta = with lib; {
>      description = "A Python client driver for Apache Cassandra";
>      homepage = "http://datastax.github.io/python-driver";
>      license = licenses.asl20;
> +    maintainers = with maintainers; [ turion ];

As I don't understand all of this completely, can you add yourself as maintainer as well?
