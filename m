From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] documentation: add documentation for buildMaven
Date: Tue, 03 Nov 2020 08:48:13 +0000
Message-ID: <100660.rc516502690@nixpkgs.nixlore.dev>
In-Reply-To: <100660.patch.b9321adf1ea9@nixpkgs.nixlore.dev>
References: <100660@nixpkgs.nixlore.dev> <100660.patch.b9321adf1ea9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100660#discussion_r516502690
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/maven.section.md b/doc/languages-frameworks/maven.section.md
> @@ -0,0 +1,355 @@
> [...]
> +    # this should be the paths from the dependency derivation
> +    makeWrapper ${jre}/bin/java $out/bin/${pname} \
> +          --add-flags "-jar $out/share/java/${pname}-${version}.jar"
> +  '';
> +}
> +```
> +
> +> Our script produces a dependency on _jre_ rather than _jdk_ to restrict the runtime closure necessary to run the application.

```suggestion
> Our script produces a dependency on `jre` rather than `jdk` to restrict the runtime closure necessary to run the application.
```

FYI, this line maybe ought to be removed, since https://github.com/NixOS/nixpkgs/issues/79490 .
