From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] itm-tools: init at 2019-11-15
Date: Mon, 06 Jul 2020 09:44:40 +0000
Message-ID: <91552.rc450107011@nixpkgs.nixlore.dev>
In-Reply-To: <91552.r442927644@nixpkgs.nixlore.dev>
References: <91552@nixpkgs.nixlore.dev> <91552.r442927644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91552#discussion_r450107011
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/itmdump/default.nix b/pkgs/development/tools/misc/itmdump/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, fetchFromGitHub, rustPlatform, pkg-config }:
> +
> +rustPlatform.buildRustPackage rec {
> +  version = "0.3.1";
> +  pname = "itm";

Swap order (since it's more canonical).

```suggestion
  pname = "itm";
  version = "0.3.1";
```
