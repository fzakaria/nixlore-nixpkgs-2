From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] documentation: add documentation for buildMaven
Date: Fri, 16 Oct 2020 07:40:15 +0000
Message-ID: <100660.rc506129787@nixpkgs.nixlore.dev>
In-Reply-To: <100660.r510224612@nixpkgs.nixlore.dev>
References: <100660@nixpkgs.nixlore.dev> <100660.r510224612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100660#discussion_r506129787
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/maven.md b/doc/languages-frameworks/maven.md
> @@ -0,0 +1,191 @@
> [...]
> +          --add-flags "-jar $out/${name}.jar" \
> +          --set M2_HOME ${maven} \
> +          --set JAVA_HOME ${jdk}
> +  '';
> +}
> +```
> +
> +This will give you an executable shell script that launches your Jar with all the dependencies available. What's great is that it leverages the _/nix/store_ so you can share & re-use already available store entries.

Share & re-use?
