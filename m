From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diskonaut: init at 0.3.0
Date: Thu, 25 Jun 2020 13:31:13 +0000
Message-ID: <91460.rc445559605@nixpkgs.nixlore.dev>
In-Reply-To: <91460.patch.2dad77e05c5e@nixpkgs.nixlore.dev>
References: <91460@nixpkgs.nixlore.dev> <91460.patch.2dad77e05c5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91460#discussion_r445559605
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/diskonaut/default.nix b/pkgs/tools/misc/diskonaut/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, rustPlatform, fetchFromGitHub }:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "diskonaut";
> +  version = "1.15.1";

```suggestion
  version = "0.3.0";
```

This version looks wrong? The latest upstream is 0.3.0:

https://github.com/imsnif/diskonaut/releases
