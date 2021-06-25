From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Apache Kafka: add 2.7.1 and 2.8.0
Date: Fri, 25 Jun 2021 09:16:57 +0000
Message-ID: <128043.rc658619874@nixpkgs.nixlore.dev>
In-Reply-To: <128043.patch.e7f46a18b5d2@nixpkgs.nixlore.dev>
References: <128043@nixpkgs.nixlore.dev> <128043.patch.e7f46a18b5d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128043#discussion_r658619874
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -61,6 +61,9 @@ mapAliases ({
>    apacheKafka_2_1 = throw "kafka 2.1 is no longer supported. Please upgrade to a newer version."; # added 2020-12-21
>    apacheKafka_2_2 = throw "kafka 2.2 is no longer supported. Please upgrade to a newer version."; # added 2020-12-21
>    apacheKafka_2_3 = throw "kafka 2.3 is no longer supported. Please upgrade to a newer version."; # added 2020-12-21
> +  apacheKafka_2_4 = throw "kafka 2.4 is no longer supported. Please upgrade to a newer version."; # added 2021-06-24
> +  apacheKafka_2_5 = throw "kafka 2.5 is no longer supported. Please upgrade to a newer version."; # added 2021-06-24
> +  apacheKafka_2_6 = throw "kafka 2.6 is no longer supported. Please upgrade to a newer version."; # added 2021-06-24

Please delete the old versions.
