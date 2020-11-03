From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] documentation: add documentation for buildMaven
Date: Tue, 03 Nov 2020 08:44:29 +0000
Message-ID: <100660.rc516500661@nixpkgs.nixlore.dev>
In-Reply-To: <100660.patch.b9321adf1ea9@nixpkgs.nixlore.dev>
References: <100660@nixpkgs.nixlore.dev> <100660.patch.b9321adf1ea9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100660#discussion_r516500661
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/maven.section.md b/doc/languages-frameworks/maven.section.md
> @@ -0,0 +1,355 @@
> [...]
> +
> +### CLASSPATH
> +
> +> This is ideal if you are providing a derivation for _nixpkgs_ and don't want to patch the project's _pom.xml_.
> +
> +We will read the Maven repository and flatten it to a single list. This list will then be concatenated with the _CLASSPATH_ separator to create the full classpath.
> +
> +We make sure to provide this classpath to the _makeWrapper_.

```suggestion
We make sure to provide this classpath to the `makeWrapper`.
```
