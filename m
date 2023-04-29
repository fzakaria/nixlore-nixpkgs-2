From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains.jcef: 611 -> 654
Date: Sat, 29 Apr 2023 23:55:09 +0000
Message-ID: <224453.rc1181142445@nixpkgs.nixlore.dev>
In-Reply-To: <224453.patch.e2a11e4e29f5@nixpkgs.nixlore.dev>
References: <224453@nixpkgs.nixlore.dev> <224453.patch.e2a11e4e29f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224453#discussion_r1181142445
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/jetbrains-jdk/jcef.nix b/pkgs/development/compilers/jetbrains-jdk/jcef.nix
> @@ -76,8 +76,8 @@ buildType = if debugBuild then "Debug" else "Release";
>  
>  in stdenv.mkDerivation rec {
>    name = "jcef-jetbrains";

```suggestion
  pname = "jcef-jetbrains";
```
