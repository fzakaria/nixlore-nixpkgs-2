From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dracula-icon-theme: init at unstable-2021-07-21
Date: Tue, 09 May 2023 14:32:03 +0000
Message-ID: <229365.rc1188701862@nixpkgs.nixlore.dev>
In-Reply-To: <229365.patch.9647ad3dc835@nixpkgs.nixlore.dev>
References: <229365@nixpkgs.nixlore.dev> <229365.patch.9647ad3dc835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229365#discussion_r1188701862
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/dracula-icon-theme/default.nix b/pkgs/data/icons/dracula-icon-theme/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  dontDropIconThemeCache = true;
> +
> +  dontPatchELF = true;
> +  dontRewriteSymlinks = true;
> +
> +  installPhase = ''
> +    runHook preInstall

```suggestion
    runHook preInstall

```
