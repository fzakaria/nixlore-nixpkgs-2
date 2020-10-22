From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] documentation: add documentation for buildMaven
Date: Thu, 22 Oct 2020 13:25:22 +0000
Message-ID: <100660.rc510158931@nixpkgs.nixlore.dev>
In-Reply-To: <100660.r512959737@nixpkgs.nixlore.dev>
References: <100660@nixpkgs.nixlore.dev> <100660.r512959737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100660#discussion_r510158931
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/maven.md b/doc/languages-frameworks/maven.md
> @@ -0,0 +1,351 @@
> [...]
> +
> +## Runnable JAR
> +
> +You are able to run `mvn compile` but how do you get a runnable artifact without having to use something like building an UberJar ?
> +
> +We will use the same repository we built above (either _double invocation_ or _buildMaven_) to setup a CLASSPATH for our JAR.
> +
> +### CLASSPATH

I'm a little bit confused about this section. In the derivation of it you create a wrapper, and that calls Main as it seems. What's the difference between this and the last example expression?
