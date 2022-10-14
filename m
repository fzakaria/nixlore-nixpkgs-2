From: "polynomial" <polynomial@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Apache Kafka upgrade to 3.x
Date: Fri, 14 Oct 2022 19:53:54 +0000
Message-ID: <185169.rc996090353@nixpkgs.nixlore.dev>
In-Reply-To: <185169.rc950370882@nixpkgs.nixlore.dev>
References: <185169@nixpkgs.nixlore.dev> <185169.rc950370882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185169#discussion_r996090353
X-GitHub-Login: polynomial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/apache-kafka/default.nix b/pkgs/servers/apache-kafka/default.nix
> @@ -1,22 +1,35 @@
> [...]
> +      sha256 = "e91e50b0aaa499795a51d984a9d00953f9a2781c51314f47ae4df8b2db1a6c9a";
> +      jre = jre;
> +    };
> +    "3.0" = {
> +      kafkaVersion = "3.0.1";
> +      scalaVersion = "2.13";
> +      sha256 = "1a95abe81dc18eafee65f5bc440ff21ba0c49bd2c6d36bf7878ee8a2e2536097";
> +      jre = jre;

done
