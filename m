From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] documentation: add documentation for buildMaven
Date: Tue, 03 Nov 2020 08:46:12 +0000
Message-ID: <100660.rc516501631@nixpkgs.nixlore.dev>
In-Reply-To: <100660.patch.b9321adf1ea9@nixpkgs.nixlore.dev>
References: <100660@nixpkgs.nixlore.dev> <100660.patch.b9321adf1ea9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100660#discussion_r516501631
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/maven.section.md b/doc/languages-frameworks/maven.section.md
> @@ -0,0 +1,355 @@
> [...]
> +Class-Path: . ../../repository/com/vdurmont/emoji-java/5.1.1/emoji-jav
> + a-5.1.1.jar ../../repository/org/json/json/20170516/json-20170516.jar
> +Created-By: Apache Maven 3.6.3
> +Build-Jdk: 1.8.0_265
> +Main-Class: Main
> +```
> +
> +We will modify the derivation above to add a symlink to our repository so that it's accessible to our JAR during the _installPhase_.

```suggestion
We will modify the derivation above to add a symlink to our repository so that it's accessible to our JAR during the `installPhase`.
```
