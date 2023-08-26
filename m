From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vcpkg: init at 2023.10.19
Date: Sat, 26 Aug 2023 20:56:13 +0000
Message-ID: <251465.rc1306564792@nixpkgs.nixlore.dev>
In-Reply-To: <251465.r1597045556@nixpkgs.nixlore.dev>
References: <251465@nixpkgs.nixlore.dev> <251465.r1597045556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251465#discussion_r1306564792
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vcpkg-tool/default.nix b/pkgs/development/tools/vcpkg-tool/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +, meson
> +, ninja
> +, openssh
> +, python3
> +, stdenv
> +, zip
> +, zstd
> +}:

```suggestion
{ lib
, stdenv
, fetchFromGitHub
, cacert
, cmake
, cmakerc
, curl
, fmt
, git
, gzip
, makeWrapper
, meson
, ninja
, openssh
, python3
, zip
, zstd
}:
```
