From: "catap" <catap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jprofiler: new package
Date: Sat, 25 Jun 2022 16:57:49 +0000
Message-ID: <178813.rc906703608@nixpkgs.nixlore.dev>
In-Reply-To: <178813.rc906609775@nixpkgs.nixlore.dev>
References: <178813@nixpkgs.nixlore.dev> <178813.rc906609775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178813#discussion_r906703608
X-GitHub-Login: catap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/java/jprofiler/default.nix b/pkgs/development/tools/java/jprofiler/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    wrapProgram $out/bin/jpanalyze --set JAVA_HOME "${jdk.home}"
> +    wrapProgram $out/bin/jprofiler --set JAVA_HOME "${jdk.home}"
> +    wrapProgram $out/bin/jpcompare --set JAVA_HOME "${jdk.home}"
> +    wrapProgram $out/bin/jpcontroller --set JAVA_HOME "${jdk.home}"
> +    wrapProgram $out/bin/jpenable --set JAVA_HOME "${jdk.home}"
> +    wrapProgram $out/bin/jpexport --set JAVA_HOME "${jdk.home}"
> +    wrapProgram $out/bin/jpintegrate --set JAVA_HOME "${jdk.home}"
> +    wrapProgram $out/bin/jpenable --set JAVA_HOME "${jdk.home}"

@azahi and I've missed that. Thanks for fixing it.
