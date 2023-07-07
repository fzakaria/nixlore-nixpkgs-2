From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tunnelx: init at 2023-07-nix
Date: Fri, 07 Jul 2023 11:33:34 +0000
Message-ID: <239739.rc1255687757@nixpkgs.nixlore.dev>
In-Reply-To: <239739.patch.35ec55c81382@nixpkgs.nixlore.dev>
References: <239739@nixpkgs.nixlore.dev> <239739.patch.35ec55c81382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239739#discussion_r1255687757
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/tunnelx/default.nix b/pkgs/applications/gis/tunnelx/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    mkdir -p $out/java
> +    cp -r Tunnel $out/java
> +    cp -r symbols $out/java
> +    cp -r tutorials $out/java

```suggestion
    mkdir -p $out/bin $out/java
    cp -r symbols Tunnel tutorials $out/java
```
