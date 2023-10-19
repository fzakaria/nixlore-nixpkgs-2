From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetporch init at unstable-2023-10-16
Date: Thu, 19 Oct 2023 06:48:50 +0000
Message-ID: <258879.rc1364997891@nixpkgs.nixlore.dev>
In-Reply-To: <258879.r1686855955@nixpkgs.nixlore.dev>
References: <258879@nixpkgs.nixlore.dev> <258879.r1686855955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258879#discussion_r1364997891
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/jetporch/default.nix b/pkgs/tools/admin/jetporch/default.nix
> @@ -0,0 +1,44 @@
> +{ lib, rustPlatform,
> +  fetchFromSourcehut,
> +  fetchurl, openssl,
> +  pkg-config,
> +  writeText,
> +  ... }:

```suggestion
{ lib,
  rustPlatform,
  fetchFromSourcehut,
  openssl,
  pkg-config,
}:
```
`...` is generally not used for package definitions in nixpkgs.
