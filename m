From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mlc: init at 3.9
Date: Tue, 03 Nov 2020 23:30:03 +0000
Message-ID: <102670.rc517015486@nixpkgs.nixlore.dev>
In-Reply-To: <102670.patch.f8e066b5ed09@nixpkgs.nixlore.dev>
References: <102670@nixpkgs.nixlore.dev> <102670.patch.f8e066b5ed09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102670#discussion_r517015486
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/mlc/default.nix b/pkgs/tools/system/mlc/default.nix
> @@ -0,0 +1,34 @@
> +{ stdenv, fetchurl, patchelf, lib }:

```suggestion
{ stdenv, fetchurl, patchelf }:
```

You can use ``with stdenv;``.
