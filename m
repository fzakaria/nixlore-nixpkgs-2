From: "eskytthe" <eskytthe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheKafka: 3.5.0, 3.4.1, 3.3.1 -> 3.3.2
Date: Fri, 30 Jun 2023 15:52:57 +0000
Message-ID: <240725.rc1248023174@nixpkgs.nixlore.dev>
In-Reply-To: <240725.rc1247878882@nixpkgs.nixlore.dev>
References: <240725@nixpkgs.nixlore.dev> <240725.rc1247878882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240725#discussion_r1248023174
X-GitHub-Login: eskytthe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18014,12 +18014,14 @@ with pkgs;
> [...]
>    ant = apacheAnt;
>  
> -  apacheKafka = apacheKafka_3_3;
> +  apacheKafka = apacheKafka_3_5;
>    apacheKafka_2_8 = callPackage ../servers/apache-kafka { majorVersion = "2.8"; };
>    apacheKafka_3_0 = callPackage ../servers/apache-kafka { majorVersion = "3.0"; };
>    apacheKafka_3_1 = callPackage ../servers/apache-kafka { majorVersion = "3.1"; };
>    apacheKafka_3_2 = callPackage ../servers/apache-kafka { majorVersion = "3.2"; };

I do not know :-) - I can live without, but I would prefer to leave the choice to the maintainer.
