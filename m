From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passes: init at 0.8
Date: Fri, 08 Sep 2023 15:33:51 +0000
Message-ID: <253801.rc1320022193@nixpkgs.nixlore.dev>
In-Reply-To: <253801.patch.19aa8c95bd09@nixpkgs.nixlore.dev>
References: <253801@nixpkgs.nixlore.dev> <253801.patch.19aa8c95bd09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253801#discussion_r1320022193
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/passes/package.nix b/pkgs/by-name/pa/passes/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    blueprint-compiler
> +    desktop-file-utils
> +    gettext
> +    meson
> +    ninja
> +    pkg-config
> +    (python3.withPackages (pp: [pp.pygobject3]))
> +    wrapGAppsHook

```suggestion
    wrapGAppsHook4
```
