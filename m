From: "phile314" <phile314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kafka: remove old versions
Date: Mon, 21 Dec 2020 18:46:54 +0000
Message-ID: <105781.rc546870008@nixpkgs.nixlore.dev>
In-Reply-To: <105781.rc546595315@nixpkgs.nixlore.dev>
References: <105781@nixpkgs.nixlore.dev> <105781.rc546595315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105781#discussion_r546870008
X-GitHub-Login: phile314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10905,15 +10905,15 @@ in
> [...]
> -  apacheKafka_0_11 = callPackage ../servers/apache-kafka { majorVersion = "0.11"; };
> -  apacheKafka_1_0 = callPackage ../servers/apache-kafka { majorVersion = "1.0"; };
> -  apacheKafka_1_1 = callPackage ../servers/apache-kafka { majorVersion = "1.1"; };
> -  apacheKafka_2_0 = callPackage ../servers/apache-kafka { majorVersion = "2.0"; };
> -  apacheKafka_2_1 = callPackage ../servers/apache-kafka { majorVersion = "2.1"; };
> -  apacheKafka_2_2 = callPackage ../servers/apache-kafka { majorVersion = "2.2"; };
> -  apacheKafka_2_3 = callPackage ../servers/apache-kafka { majorVersion = "2.3"; };
> +  apacheKafka_0_9 = throw "kafka 0.9 is no longer supported. Please upgrade to a newer version.";

Done.
