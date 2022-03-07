From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: rename name to pname&version
Date: Mon, 07 Mar 2022 16:45:37 +0000
Message-ID: <163131.rc820895568@nixpkgs.nixlore.dev>
In-Reply-To: <163131.patch.783d2679e5bb@nixpkgs.nixlore.dev>
References: <163131@nixpkgs.nixlore.dev> <163131.patch.783d2679e5bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163131#discussion_r820895568
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/jre.nix b/pkgs/development/compilers/openjdk/jre.nix
> @@ -7,7 +7,7 @@
>  
>  let
>    jre = stdenv.mkDerivation {
> -    name = "${jdk.name}-minimal-jre";
> +    pname = "jre-minimal";

I think there are other jdk's.
```suggestion
    pname = "${jdk.pname}-minimal";
```
