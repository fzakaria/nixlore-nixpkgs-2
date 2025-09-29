From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oregano: init at 0.84.43
Date: Mon, 29 Sep 2025 08:24:35 +0000
Message-ID: <237470.rc2387108160@nixpkgs.nixlore.dev>
In-Reply-To: <237470.patch.6cb0d4e423f4@nixpkgs.nixlore.dev>
References: <237470@nixpkgs.nixlore.dev> <237470.patch.6cb0d4e423f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237470#discussion_r2387108160
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/oregano/package.nix b/pkgs/by-name/or/oregano/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +  makeWrapper,
> +  ngspice,
> +  perl,
> +  pkg-config,
> +  python3,
> +  stdenv,
> +  wafHook,
> +  wrapGAppsHook,

```suggestion
  wrapGAppsHook3,
```
Need to use a specific version by now. Also replace the usage below.
