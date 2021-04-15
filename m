From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wcslib: 7.5 -> 7.6
Date: Thu, 15 Apr 2021 20:15:11 +0000
Message-ID: <119504.rc614363177@nixpkgs.nixlore.dev>
In-Reply-To: <119504.patch.1fe8564db892@nixpkgs.nixlore.dev>
References: <119504@nixpkgs.nixlore.dev> <119504.patch.1fe8564db892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119504#discussion_r614363177
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/astronomy/wcslib/default.nix b/pkgs/development/libraries/science/astronomy/wcslib/default.nix
> @@ -2,19 +2,14 @@
> [...]
> -
> -  prePatch = ''
> -    substituteInPlace GNUmakefile --replace 2775 0775
> -    substituteInPlace C/GNUmakefile --replace 2775 0775
> -  '';
> +  nativeBuildInputs = [ flex ];
>  
>    enableParallelBuilding = true;

```suggestion
  enableParallelBuilding = true;
  
  outputs = [ "out" "man" ];
```
