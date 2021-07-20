From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arj: init at 3.10.22
Date: Tue, 20 Jul 2021 12:37:08 +0000
Message-ID: <130647.rc673082179@nixpkgs.nixlore.dev>
In-Reply-To: <130647.patch.37601fd76d96@nixpkgs.nixlore.dev>
References: <130647@nixpkgs.nixlore.dev> <130647.patch.37601fd76d96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130647#discussion_r673082179
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/arj/default.nix b/pkgs/tools/archivers/arj/default.nix
> @@ -0,0 +1,150 @@
> +{stdenv, lib, fetchurl, fetchpatch, autoconf, automake}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "arj";
> +  version = "3.10.22";
> +  src = fetchurl {

```suggestion
  version = "3.10.22";

  src = fetchurl {
```
