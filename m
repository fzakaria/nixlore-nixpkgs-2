From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] omnisharp-roslyn: fix outdated built-in msbuild for unity
Date: Thu, 31 Dec 2020 08:22:34 +0000
Message-ID: <98435.rc550426575@nixpkgs.nixlore.dev>
In-Reply-To: <98435@nixpkgs.nixlore.dev>
References: <98435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98435#discussion_r550426575
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28061,7 +28061,7 @@ in
>      stdenv = crossLibcStdenv;
>      };
>  
> -  omnisharp-roslyn = callPackage ../development/tools/omnisharp-roslyn { };
> +  omnisharp-roslyn = callPackage ../development/tools/omnisharp-roslyn { mono = mono6; };

```suggestion
  omnisharp-roslyn = callPackage ../development/tools/omnisharp-roslyn { };
```
