From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inav-blackbox-tools: init at 2021-04-22
Date: Sun, 25 Apr 2021 09:42:35 +0000
Message-ID: <120573.rc619785401@nixpkgs.nixlore.dev>
In-Reply-To: <120573.patch.580e83525b71@nixpkgs.nixlore.dev>
References: <120573@nixpkgs.nixlore.dev> <120573.patch.580e83525b71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120573#discussion_r619785401
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/inav-blackbox-tools/default.nix b/pkgs/tools/misc/inav-blackbox-tools/default.nix
> @@ -0,0 +1,35 @@
> +{ lib, stdenv, fetchFromGitHub, pkg-config, cairo }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "inav-blackbox-tools";
> +  version = "2021-04-22";

If using a git commit, the convention is "unstable-YYYY-MM-DD": https://nixos.org/manual/nixpkgs/unstable/#sec-package-naming

```suggestion
  version = "unstable-2021-04-22";
```
