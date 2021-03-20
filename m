From: "cust0dian-old" <cust0dian-old@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adoptopenjdk: add 16.0.0
Date: Sat, 20 Mar 2021 00:15:22 +0000
Message-ID: <116781.rc598031874@nixpkgs.nixlore.dev>
In-Reply-To: <116781.rc597284378@nixpkgs.nixlore.dev>
References: <116781@nixpkgs.nixlore.dev> <116781.rc597284378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116781#discussion_r598031874
X-GitHub-Login: cust0dian-old
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/adoptopenjdk-bin/sources.json b/pkgs/development/compilers/adoptopenjdk-bin/sources.json
> @@ -146,27 +146,27 @@
>        "jdk": {
>          "hotspot": {
>            "aarch64": {
> -            "build": "8",
> +            "build": "8.1",

Looks like https://github.com/NixOS/nixpkgs/pull/113120 landed into `master` now so updates to Java 8-15 releases are no longer part of this PR (sorry, I didn't notice there was already a PR for those updates), so this PR is purely about adding Java 16 releases now
