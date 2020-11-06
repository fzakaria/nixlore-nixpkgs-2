From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coursier: Add update script
Date: Fri, 06 Nov 2020 02:24:55 +0000
Message-ID: <102982.rc518486523@nixpkgs.nixlore.dev>
In-Reply-To: <102982.patch.8846bd9f79bc@nixpkgs.nixlore.dev>
References: <102982@nixpkgs.nixlore.dev> <102982.patch.8846bd9f79bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102982#discussion_r518486523
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/coursier/default.nix b/pkgs/development/tools/coursier/default.nix
> @@ -23,12 +30,42 @@ stdenv.mkDerivation rec {
> [...]
> +    fi
>    '';
>  
>    meta = with stdenv.lib; {
>      homepage = "https://get-coursier.io/";
> -    description = "A Scala library to fetch dependencies from Maven / Ivy repositories";
> +    description =
> +      "A Scala library to fetch dependencies from Maven / Ivy repositories";

```suggestion
    description = "A Scala library to fetch dependencies from Maven / Ivy repositories";
```
