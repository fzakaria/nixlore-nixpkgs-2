From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meta.pkgConfigModules: Init convention
Date: Fri, 03 Feb 2023 13:30:35 +0000
Message-ID: <214304.rc1095801692@nixpkgs.nixlore.dev>
In-Reply-To: <214304.patch.6e4a1b18d995@nixpkgs.nixlore.dev>
References: <214304@nixpkgs.nixlore.dev> <214304.patch.6e4a1b18d995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214304#discussion_r1095801692
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/pkg-config.section.md b/doc/languages-frameworks/pkg-config.section.md
> @@ -4,6 +4,46 @@
> [...]
> +
> +The [`validatePkgConfig` setup hook](https://nixos.org/manual/nixpkgs/stable/#validatepkgconfig), for packages that provide pkg-config modules.
> +
> +## Accessing packages via pkg-config module name
> +
> +### Within Nixpkgs
> +
> +A [setup hook](#setup-hook-pkg-config) is bundled with in the `pkg-config` package to bring a derivation's declared build inputs into the environment.

```suggestion
A [setup hook](#setup-hook-pkg-config) is bundled in the `pkg-config` package to bring a derivation's declared build inputs into the environment.
```
