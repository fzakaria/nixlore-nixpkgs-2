From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ktfmt: init at 0.46
Date: Thu, 21 Sep 2023 03:45:48 +0000
Message-ID: <256117.rc1332405917@nixpkgs.nixlore.dev>
In-Reply-To: <256117.r1636832585@nixpkgs.nixlore.dev>
References: <256117@nixpkgs.nixlore.dev> <256117.r1636832585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256117#discussion_r1332405917
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ktfmt/default.nix b/pkgs/development/tools/ktfmt/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-OIbJ+J5LX6SPv5tuAiY66v/edeM7nFPHj90GXV6zaxw=";
> +  };
> +
> +  mvnHash = "sha256-pzMjkkdkbVqVxZPW2I0YWPl5/l6+SyNkhd6gkm9Uoyc=";
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +  installPhase = ''

```suggestion
  installPhase = ''
  runHook preInstall
  
```
