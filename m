From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dracula-icon-theme: init at unstable-2021-07-21
Date: Thu, 04 May 2023 16:34:38 +0000
Message-ID: <229365.rc1185253825@nixpkgs.nixlore.dev>
In-Reply-To: <229365.patch.9647ad3dc835@nixpkgs.nixlore.dev>
References: <229365@nixpkgs.nixlore.dev> <229365.patch.9647ad3dc835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229365#discussion_r1185253825
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/dracula-icon-theme/default.nix b/pkgs/data/icons/dracula-icon-theme/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  dontPatchELF = true;
> +  dontRewriteSymlinks = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/share/icons/${themeName}
> +    cp -a * $out/share/icons/${themeName}/

```suggestion
    mkdir -p $out/share/icons/Dracula
    cp -a * $out/share/icons/Dracula/
```
