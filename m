From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] footswitch: init at unstable-2021-03-17
Date: Fri, 13 Aug 2021 09:36:26 +0000
Message-ID: <133691.rc688381903@nixpkgs.nixlore.dev>
In-Reply-To: <133691.patch.b461164ebcf1@nixpkgs.nixlore.dev>
References: <133691@nixpkgs.nixlore.dev> <133691.patch.b461164ebcf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133691#discussion_r688381903
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/footswitch/default.nix b/pkgs/tools/inputmethods/footswitch/default.nix
> @@ -0,0 +1,35 @@
> +{ lib, stdenv, fetchFromGitHub, pkg-config, hidapi }:
> +
> +stdenv.mkDerivation {
> +  pname = "footswitch";
> +  version = "1.0+20210317.aa0b10f";

The [nixpkgs manual requires](https://nixos.org/manual/nixpkgs/stable/#sec-package-naming) the usage of the `unstable-YYYY-MM-DD` format for packaging unreleased software.

```suggestion
  version = "unstable-2021-03-17";
```
