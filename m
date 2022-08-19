From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Apache Kafka upgrade to 3.x
Date: Fri, 19 Aug 2022 16:26:20 +0000
Message-ID: <185169.rc950371307@nixpkgs.nixlore.dev>
In-Reply-To: <185169.patch.e55474ecc3e5@nixpkgs.nixlore.dev>
References: <185169@nixpkgs.nixlore.dev> <185169.patch.e55474ecc3e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185169#discussion_r950371307
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15296,9 +15296,11 @@ with pkgs;
>    apacheAnt_1_9 = callPackage ../development/tools/build-managers/apache-ant/1.9.nix { };
>    ant = apacheAnt;
>  
> -  apacheKafka = apacheKafka_2_8;
> -  apacheKafka_2_7 = callPackage ../servers/apache-kafka { majorVersion = "2.7"; };
> +  apacheKafka = apacheKafka_3_2;

Do we need a changelog entry for the bump?
