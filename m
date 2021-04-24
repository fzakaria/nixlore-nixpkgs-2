From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openjfx-modular-sdk, openjfx-sdk: add OpenJFX SDK
Date: Sat, 24 Apr 2021 11:50:48 +0000
Message-ID: <114559.rc619649386@nixpkgs.nixlore.dev>
In-Reply-To: <114559.patch.3cb1d6633361@nixpkgs.nixlore.dev>
References: <114559@nixpkgs.nixlore.dev> <114559.patch.3cb1d6633361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114559#discussion_r619649386
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/openjfx/16.nix b/pkgs/development/compilers/openjdk/openjfx/16.nix
> @@ -69,47 +69,73 @@ let
> [...]
> -  meta = with lib; {
> -    homepage = "http://openjdk.java.net/projects/openjfx/";
> -    license = licenses.gpl2;
> -    description = "The next-generation Java client toolkit";
> -    maintainers = with maintainers; [ abbradar ];
> -    platforms = [ "i686-linux" "x86_64-linux" ];
> +    meta = with lib; {
> +      homepage = "http://openjdk.java.net/projects/openjfx/";

```suggestion
      homepage = "https://openjdk.java.net/projects/openjfx/";
```
