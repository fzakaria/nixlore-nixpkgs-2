From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Apache Kafka upgrade to 3.x
Date: Wed, 19 Oct 2022 20:47:04 +0000
Message-ID: <185169.rc999919191@nixpkgs.nixlore.dev>
In-Reply-To: <185169.patch.e55474ecc3e5@nixpkgs.nixlore.dev>
References: <185169@nixpkgs.nixlore.dev> <185169.patch.e55474ecc3e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185169#discussion_r999919191
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/kafka.nix b/nixos/tests/kafka.nix
> @@ -74,6 +74,10 @@ let
>    }) { inherit system; });
>  
>  in with pkgs; {
> -  kafka_2_7  = makeKafkaTest "kafka_2_7"  apacheKafka_2_7;
>    kafka_2_8  = makeKafkaTest "kafka_2_8"  apacheKafka_2_8;
> +  kafka_3_0  = makeKafkaTest "kafka_3_0"  apacheKafka_3_0;
> +  kafka_3_1  = makeKafkaTest "kafka_3_1"  apacheKafka_3_1;
> +  kafka_3_2  = makeKafkaTest "kafka_3_2"  apacheKafka_3_2;

Do we really need to keep all those versions?
