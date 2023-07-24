From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/fonts: rename fonts.fonts option to fonts.packages, other cleanups
Date: Mon, 24 Jul 2023 20:26:28 +0000
Message-ID: <244332.rc1272719875@nixpkgs.nixlore.dev>
In-Reply-To: <244332.patch.83793ca89802@nixpkgs.nixlore.dev>
References: <244332@nixpkgs.nixlore.dev> <244332.patch.83793ca89802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244332#discussion_r1272719875
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -121,6 +121,8 @@
>  
>  - `buildGoModule` `go-modules` attrs have been renamed to `goModules`.
>  
> +- The `fonts.fonts` option has been renamed to `fonts.packages`.

You should mention `enableDefaultPackages` too, no?
