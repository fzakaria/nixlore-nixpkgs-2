From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smallstep: 0.13.3 -> 0.14.6
Date: Sun, 29 Nov 2020 03:28:25 +0000
Message-ID: <93711.rc532148995@nixpkgs.nixlore.dev>
In-Reply-To: <93711.patch.ba89f01861d2@nixpkgs.nixlore.dev>
References: <93711@nixpkgs.nixlore.dev> <93711.patch.ba89f01861d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93711#discussion_r532148995
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/step-ca/default.nix b/pkgs/tools/security/step-ca/default.nix
> @@ -1,19 +1,30 @@
> -{ lib, buildGoPackage, fetchFromGitHub }:
> +{ lib, stdenv, pkgconfig, pcsclite, buildGoModule, fetchFromGitHub, darwin }:

```suggestion
{ lib, stdenv, pkg-config, pcsclite, buildGoModule, fetchFromGitHub, PCSC }:
```

Please inerhit PCSC in top-level.nix.
