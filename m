From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gobject-introspection: support cross-compilation
Date: Sat, 11 Jun 2022 01:00:23 +0000
Message-ID: <176464.rc894956318@nixpkgs.nixlore.dev>
In-Reply-To: <176464.patch.79d349b0877c@nixpkgs.nixlore.dev>
References: <176464@nixpkgs.nixlore.dev> <176464.patch.79d349b0877c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176464#discussion_r894956318
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gobject-introspection/wrapper.nix b/pkgs/development/libraries/gobject-introspection/wrapper.nix
> @@ -0,0 +1,35 @@
> [...]
> +, makeWrapper
> +, buildEnv
> +, writeText
> +, runCommand
> +, buildPackages
> +, gobject-introspection-unwrapped
> +, pkgsHostHost
> +, pkgsBuildBuild

```suggestion
```
