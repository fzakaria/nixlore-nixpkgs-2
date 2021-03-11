From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] kodi: plugins cleanup
Date: Thu, 11 Mar 2021 01:39:15 +0000
Message-ID: <115871.rc592004424@nixpkgs.nixlore.dev>
In-Reply-To: <115871.patch.901b43d439db@nixpkgs.nixlore.dev>
References: <115871@nixpkgs.nixlore.dev> <115871.patch.901b43d439db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115871#discussion_r592004424
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/packages.nix b/pkgs/applications/video/kodi/packages.nix
> @@ -48,36 +43,45 @@ let self = rec {
> [...]
> +    name = "kodi-" + name;
>  
>      dontStrip = true;
>  
>      extraRuntimeDependencies = [ ];
>  
>      installPhase = ''
>        ${if sourceDir == null then "" else "cd $src/$sourceDir"}

```suggestion
      cd $src/$sourceDir
```
Not fully sure if that would work but it would look a bit cleaner I think.
