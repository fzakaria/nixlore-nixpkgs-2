From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Apache Kafka: add 2.7.1 and 2.8.0
Date: Wed, 04 Aug 2021 14:54:51 +0000
Message-ID: <128043.rc682695211@nixpkgs.nixlore.dev>
In-Reply-To: <128043.patch.bcd9520cb67e@nixpkgs.nixlore.dev>
References: <128043@nixpkgs.nixlore.dev> <128043.patch.bcd9520cb67e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128043#discussion_r682695211
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/apache-kafka/default.nix b/pkgs/servers/apache-kafka/default.nix
> @@ -23,6 +23,18 @@ let
>        sha256 = "1a2kd4r6f8z7qf886nnq9f350sblzzdi230j2hll7x156888573y";
>        jre = jre11;
>      };

Those should also be deleted.
