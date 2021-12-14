From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nanosaur: init at unstable-2021-12-03
Date: Tue, 14 Dec 2021 19:49:15 +0000
Message-ID: <150746.rc768993161@nixpkgs.nixlore.dev>
In-Reply-To: <150746.patch.98f026b5d12c@nixpkgs.nixlore.dev>
References: <150746@nixpkgs.nixlore.dev> <150746.patch.98f026b5d12c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150746#discussion_r768993161
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/nanosaur/default.nix b/pkgs/games/nanosaur/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  lib, stdenv, fetchgit, SDL2, cmake, makeWrapper
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "nanosaur";
> +  version = "unstable-2021-12-03";
> +
> +  rev = "cbe903e7f8839794fbe572ea4c811e2c802a4038";

```suggestion
```
