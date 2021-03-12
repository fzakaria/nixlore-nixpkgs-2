From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 7zz: init at 21.01
Date: Fri, 12 Mar 2021 16:21:17 +0000
Message-ID: <116054.rc593295637@nixpkgs.nixlore.dev>
In-Reply-To: <116054.patch.ea0a4d3dc37d@nixpkgs.nixlore.dev>
References: <116054@nixpkgs.nixlore.dev> <116054.patch.ea0a4d3dc37d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116054#discussion_r593295637
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/7zz/default.nix b/pkgs/tools/archivers/7zz/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  nativeBuildInputs = [ autoPatchelfHook ];
> +  buildInputs = [ stdenv.cc.cc.lib ];
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    runHook postBuild
> +  '';
> +

```suggestion
  dontBuild = false;
```
