From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dura: init at 0.1.0
Date: Fri, 07 Jan 2022 11:55:21 +0000
Message-ID: <153803.rc780218865@nixpkgs.nixlore.dev>
In-Reply-To: <153803.patch.8cb070da131c@nixpkgs.nixlore.dev>
References: <153803@nixpkgs.nixlore.dev> <153803.patch.8cb070da131c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153803#discussion_r780218865
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/dura/default.nix b/pkgs/development/tools/misc/dura/default.nix
> @@ -0,0 +1,39 @@
> +{ lib, fetchFromGitHub, rustPlatform, pkgs }:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "dura";
> +  version = "a41863879772650f2538a978ca926357bae674db";

```suggestion
  version = "unstable-2022-01-07";
```

Per the [Nixpkgs naming conventions](https://nixos.org/manual/nixpkgs/stable/#sec-package-naming) (also in the commit message)
