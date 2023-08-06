From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.05] apache-jena-fuseki: 4.8.0 -> 4.9.0, add a test
Date: Sun, 06 Aug 2023 23:18:19 +0000
Message-ID: <244709.rc1285274579@nixpkgs.nixlore.dev>
In-Reply-To: <244709.patch.6fc7596c44c6@nixpkgs.nixlore.dev>
References: <244709@nixpkgs.nixlore.dev> <244709.patch.6fc7596c44c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244709#discussion_r1285274579
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/apache-jena/fuseki-test.nix b/pkgs/servers/nosql/apache-jena/fuseki-test.nix
> @@ -0,0 +1,18 @@
> +{ lib, runCommandNoCC, apache-jena-fuseki, curl }:

```suggestion
{ lib, runCommand, apache-jena-fuseki, curl }:
```
This is an alias and breaks eval. Please fix asap!
