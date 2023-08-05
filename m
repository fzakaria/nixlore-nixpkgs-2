From: "wirew0rm" <wirew0rm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scenebuilder: 15.0.1 -> 20.0.0, enable javaFX and webkit
Date: Sat, 05 Aug 2023 22:15:47 +0000
Message-ID: <239254.rc1285128800@nixpkgs.nixlore.dev>
In-Reply-To: <239254.rc1285109709@nixpkgs.nixlore.dev>
References: <239254@nixpkgs.nixlore.dev> <239254.rc1285109709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239254#discussion_r1285128800
X-GitHub-Login: wirew0rm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/scenebuilder/default.nix b/pkgs/development/tools/scenebuilder/default.nix
> @@ -32,7 +45,7 @@ maven.buildMavenPackage rec {
>    '';
>  
>    postFixup = ''
> -    makeWrapper ${jre}/bin/java $out/bin/${pname} \
> +    makeWrapper ${jdk}/bin/java $out/bin/${pname} \

I just saw that some packages use it and it's also used in the nixpkgs manual example so i just assumed that there would be some difference. If i find the time i'll look into jre_minimal, but for a development tool it's also not that critical.
