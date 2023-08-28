From: "ditsuke" <ditsuke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] modern-cpp-kafka: init at 2023.03.07
Date: Mon, 28 Aug 2023 10:48:15 +0000
Message-ID: <251825.rc1307268879@nixpkgs.nixlore.dev>
In-Reply-To: <251825.rc1306715800@nixpkgs.nixlore.dev>
References: <251825@nixpkgs.nixlore.dev> <251825.rc1306715800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251825#discussion_r1307268879
X-GitHub-Login: ditsuke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/modern-cpp-kafka/default.nix b/pkgs/development/libraries/modern-cpp-kafka/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  outputs = [ "out" ];
> +
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/morganstanley/modern-cpp-kafka";
> +    description = "A C++ API for Kafka clients (i.e. KafkaProducer, KafkaConsumer, AdminClient)";
> +    license = licenses.asl20;
> +    platforms = platforms.unix;

done
