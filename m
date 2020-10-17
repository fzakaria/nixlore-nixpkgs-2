From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] documentation: add documentation for buildMaven
Date: Sat, 17 Oct 2020 07:26:26 +0000
Message-ID: <100660.rc506850182@nixpkgs.nixlore.dev>
In-Reply-To: <100660@nixpkgs.nixlore.dev>
References: <100660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100660#discussion_r506850182
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/maven.md b/doc/languages-frameworks/maven.md
> @@ -0,0 +1,298 @@
> [...]
> +    # this should be the paths from the dependency derivation
> +    makeWrapper ${jre}/bin/java $out/bin/${pname} \
> +          --add-flags "-jar $out/${pname}-${version}.jar"
> +  '';
> +}
> +```
> +
> +> Our script relies in _jre_ rather than _jdk_ to restrict the runtime closure necessary to run the application.

```suggestion
> Our script produces a dependency on _jre_ rather than _jdk_ to restrict the runtime closure necessary to run the application.
```
