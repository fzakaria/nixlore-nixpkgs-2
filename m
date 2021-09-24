From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build2: split out dependencies
Date: Fri, 24 Sep 2021 23:54:19 +0000
Message-ID: <139347.rc715956051@nixpkgs.nixlore.dev>
In-Reply-To: <139347.patch.3332be9a8b0a@nixpkgs.nixlore.dev>
References: <139347@nixpkgs.nixlore.dev> <139347.patch.3332be9a8b0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139347#discussion_r715956051
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/build2/bdep.nix b/pkgs/development/tools/build-managers/build2/bdep.nix
> @@ -0,0 +1,50 @@
> +{ lib, stdenv
> +, build2
> +, fetchurl
> +, libbpkg
> +, libbutl
> +, libodb
> +, libodb-sqlite
> +

```suggestion
```
