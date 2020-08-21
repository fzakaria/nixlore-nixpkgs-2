From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] itm-tools: init at 2019-11-15
Date: Fri, 21 Aug 2020 13:30:16 +0000
Message-ID: <91552.rc474697822@nixpkgs.nixlore.dev>
In-Reply-To: <91552.patch.e803a0cf6c5f@nixpkgs.nixlore.dev>
References: <91552@nixpkgs.nixlore.dev> <91552.patch.e803a0cf6c5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91552#discussion_r474697822
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/itm-tools/default.nix b/pkgs/development/tools/misc/itm-tools/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, fetchFromGitHub, rustPlatform, pkg-config }:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "itm-tools";
> +  version = "2019-11-15";

```suggestion
  version = "unstable-2019-11-15";
```
