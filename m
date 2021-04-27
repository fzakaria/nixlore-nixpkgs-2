From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add package for numworks epsilon
Date: Tue, 27 Apr 2021 13:31:29 +0000
Message-ID: <120613.rc621211170@nixpkgs.nixlore.dev>
In-Reply-To: <120613.patch.95b40e4143c3@nixpkgs.nixlore.dev>
References: <120613@nixpkgs.nixlore.dev> <120613.patch.95b40e4143c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120613#discussion_r621211170
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/numworks-epsilon/default.nix b/pkgs/applications/science/math/numworks-epsilon/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    binDir=./output/release/simulator/linux/
> +    mv $binDir/epsilon.bin $binDir/epsilon

```suggestion
    mv output/release/simulator/linux/{epsilon.bin,epsilon}
```
