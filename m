From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meta.pkgConfigModules: Init convention
Date: Tue, 07 Feb 2023 12:50:56 +0000
Message-ID: <214304.rc1098618188@nixpkgs.nixlore.dev>
In-Reply-To: <214304.rc1098577468@nixpkgs.nixlore.dev>
References: <214304@nixpkgs.nixlore.dev> <214304.rc1098577468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214304#discussion_r1098618188
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/pkg-config.section.md b/doc/languages-frameworks/pkg-config.section.md
> @@ -4,6 +4,48 @@
> [...]
> +
> +```
> +{ pkg-config, testers, ... }:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  ...
> +
> +  nativeBuildInputs = [ pkg-config validatePkgConfig ];

That hook predates this work. We were just documenting it.
