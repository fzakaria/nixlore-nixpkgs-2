From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Apache Kafka upgrade to 3.x
Date: Fri, 19 Aug 2022 16:25:52 +0000
Message-ID: <185169.rc950370882@nixpkgs.nixlore.dev>
In-Reply-To: <185169.patch.fcf5df8aadb4@nixpkgs.nixlore.dev>
References: <185169@nixpkgs.nixlore.dev> <185169.patch.fcf5df8aadb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185169#discussion_r950370882
X-GitHub-Login: SuperSandro2000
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

```suggestion
      jre = jdk17_headless;
```
