From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenvBootstrapTools: native aarch64-darwin build
Date: Tue, 07 Feb 2023 21:57:18 +0000
Message-ID: <202347.rc1099305216@nixpkgs.nixlore.dev>
In-Reply-To: <202347.patch.487e2955f8d0@nixpkgs.nixlore.dev>
References: <202347@nixpkgs.nixlore.dev> <202347.patch.487e2955f8d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202347#discussion_r1099305216
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/dumpnar/default.nix b/pkgs/tools/archivers/dumpnar/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "dumpnar";
> +  version = "20130101";

```suggestion
  version = "unstable-2013-01-01";
```
