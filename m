From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Apache Kafka upgrade to 3.x
Date: Fri, 19 Aug 2022 16:25:36 +0000
Message-ID: <185169.rc950370671@nixpkgs.nixlore.dev>
In-Reply-To: <185169.patch.fcf5df8aadb4@nixpkgs.nixlore.dev>
References: <185169@nixpkgs.nixlore.dev> <185169.patch.fcf5df8aadb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185169#discussion_r950370671
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/apache-kafka/default.nix b/pkgs/servers/apache-kafka/default.nix
> @@ -1,22 +1,35 @@
> [...]
> -      kafkaVersion = "2.7.1";
> +    "3.2" = {
> +      kafkaVersion = "3.2.1";
>        scalaVersion = "2.13";
> -      sha256 = "1qv6blf99211bc80xnd4k42r9v9c5vilyqkplyhsa6hqymg32gfa";
> -      jre = jre11;
> +      sha256 = "440fe73d73ebb78ee0d7accbfd69f53e2281544cf18ea6672c85ef4f6734170b";
> +      jre = jre;

```suggestion
      jre = jdk17_headless;
```
