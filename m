From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build2: split out dependencies
Date: Fri, 24 Sep 2021 23:57:24 +0000
Message-ID: <139347.rc715956755@nixpkgs.nixlore.dev>
In-Reply-To: <139347.rc715955222@nixpkgs.nixlore.dev>
References: <139347@nixpkgs.nixlore.dev> <139347.rc715955222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139347#discussion_r715956755
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libbpkg/default.nix b/pkgs/development/libraries/libbpkg/default.nix
> @@ -0,0 +1,48 @@
> +{ lib, stdenv
> +, build2
> +, fetchurl
> +, libbutl
> +

I like an empty line to separate packages from options, but I don't feel strongly about it. I'll remove them.
