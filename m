From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groovy-language-server: init at 2023-03-20
Date: Fri, 25 Aug 2023 17:16:41 +0000
Message-ID: <250945.rc1305935754@nixpkgs.nixlore.dev>
In-Reply-To: <250945.patch.83efd07c0098@nixpkgs.nixlore.dev>
References: <250945@nixpkgs.nixlore.dev> <250945.patch.83efd07c0098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250945#discussion_r1305935754
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/groovy-language-server/default.nix b/pkgs/development/tools/groovy-language-server/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    ls -la build/libs
> +

```suggestion
```
