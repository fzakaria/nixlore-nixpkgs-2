From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: add derivation to generate bespoke minimal JRE's
Date: Tue, 03 Nov 2020 17:05:56 +0000
Message-ID: <98383.rc516823387@nixpkgs.nixlore.dev>
In-Reply-To: <98383.patch.d4efa08b536d@nixpkgs.nixlore.dev>
References: <98383@nixpkgs.nixlore.dev> <98383.patch.d4efa08b536d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98383#discussion_r516823387
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9267,10 +9267,19 @@ in
>    /* default JDK */
>  
>    jdk = jdk14;
> -  # jdk14 lacks a jre output. See https://github.com/NixOS/nixpkgs/issues/79490
> +
> +  # Since the introduction of the module system in Java 9, Java no longer ships
> +  # a separate JRE package.

```suggestion
  # Since the introduction of the Java Platform Module System in Java 9, Java 
  # no longer ships a separate JRE package.
```
