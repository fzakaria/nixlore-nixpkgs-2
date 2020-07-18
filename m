From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wormhole-william: init at v1.0.4
Date: Sat, 18 Jul 2020 09:49:20 +0000
Message-ID: <93030.rc456772526@nixpkgs.nixlore.dev>
In-Reply-To: <93030.patch.3993e223ff3b@nixpkgs.nixlore.dev>
References: <93030@nixpkgs.nixlore.dev> <93030.patch.3993e223ff3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93030#discussion_r456772526
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wormhole-william/default.nix b/pkgs/tools/networking/wormhole-william/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule rec {
> +  pname = "wormhole-william";
> +  version = "1.0.4";
> +
> +  goPackagePath = "github.com/psanford/wormhole-william";

Not needed with `buildGoModule`.

```suggestion
```
