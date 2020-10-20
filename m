From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] documentation: add documentation for buildMaven
Date: Tue, 20 Oct 2020 17:14:54 +0000
Message-ID: <100660.rc508701708@nixpkgs.nixlore.dev>
In-Reply-To: <100660.r512959737@nixpkgs.nixlore.dev>
References: <100660@nixpkgs.nixlore.dev> <100660.r512959737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100660#discussion_r508701708
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/maven.md b/doc/languages-frameworks/maven.md
> @@ -0,0 +1,351 @@
> [...]
> +
> +# Maven
> +
> +Maven is a well-known build tool for the Java ecosystem however it has some challenges when integrating into the Nix build system.
> +
> +The following provides a list of common patterns with how to package a Maven project (or any JVM language that can export to Maven) as a Nix  package.
> +
> +For the purposes of this project let's consider a very basic Maven project with the following _pom.xml_ with a single dependency on [emoji-java](https://github.com/vdurmont/emoji-java).

```suggestion
For the purposes of this example let's consider a very basic Maven project with the following _pom.xml_ with a single dependency on [emoji-java](https://github.com/vdurmont/emoji-java).
```
