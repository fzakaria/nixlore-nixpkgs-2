From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] contour: 0.3.1.200 -> 0.3.12.262
Date: Thu, 30 Nov 2023 22:57:29 +0000
Message-ID: <238711.rc1411385426@nixpkgs.nixlore.dev>
In-Reply-To: <238711.patch.9041c780be34@nixpkgs.nixlore.dev>
References: <238711@nixpkgs.nixlore.dev> <238711.patch.9041c780be34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238711#discussion_r1411385426
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/termbench-pro/default.nix b/pkgs/development/libraries/termbench-pro/default.nix
> @@ -0,0 +1,33 @@
> +{ lib, stdenv, fetchFromGitHub, cmake, fmt }:
> +
> +stdenv.mkDerivation {
> +  pname = "termbench-pro";
> +  version = "unstable-2023-01-26";

```suggestion
  version = "0.0.0-unstable-2023-01-26";
```

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming
