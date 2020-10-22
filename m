From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] documentation: add documentation for buildMaven
Date: Thu, 22 Oct 2020 18:32:06 +0000
Message-ID: <100660.rc510373461@nixpkgs.nixlore.dev>
In-Reply-To: <100660.rc510160214@nixpkgs.nixlore.dev>
References: <100660@nixpkgs.nixlore.dev> <100660.rc510160214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100660#discussion_r510373461
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/maven.md b/doc/languages-frameworks/maven.md
> @@ -0,0 +1,351 @@
> [...]
> +    makeWrapper ${jre}/bin/java $out/bin/${pname} \
> +          --add-flags "-classpath $out/share/java/${pname}-${version}.jar:${classpath}" \
> +          --add-flags "Main"
> +  '';
> +}
> +```
> +
> +### MANIFEST file via Maven Plugin

I added such sections.
