From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] documentation: add documentation for buildMaven
Date: Thu, 22 Oct 2020 13:18:23 +0000
Message-ID: <100660.rc510153787@nixpkgs.nixlore.dev>
In-Reply-To: <100660.r512959737@nixpkgs.nixlore.dev>
References: <100660@nixpkgs.nixlore.dev> <100660.r512959737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100660#discussion_r510153787
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/maven.md b/doc/languages-frameworks/maven.md
> @@ -0,0 +1,351 @@
> [...]
> +        └── maven-demo-1.0.jar
> +
> +2 directories, 1 file
> +```
> +
> +## Runnable JAR
> +
> +You are able to run `mvn compile` but how do you get a runnable artifact without having to use something like building an UberJar ?

I don't know what is UberJar. Is it worth mentioning? How about:

```suggestion
The previous example builds a `jar` file but that's not a file one can run. You need to use it with `java -jar $out/share/java/output.jar`. The following explains how to use `makeWrapper` in order to make the derivation produce an executable that will run the JAR file you created. 
```
