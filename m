From: "michaelCTS" <michaelCTS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init: chromium darwin
Date: Tue, 25 Jul 2023 15:38:03 +0000
Message-ID: <244152.rc1273741934@nixpkgs.nixlore.dev>
In-Reply-To: <244152.rc1271353690@nixpkgs.nixlore.dev>
References: <244152@nixpkgs.nixlore.dev> <244152.rc1271353690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244152#discussion_r1273741934
X-GitHub-Login: michaelCTS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/extract-darwin-app/default.nix b/pkgs/build-support/extract-darwin-app/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +  stdenv,
> +  makeWrapper,
> +  undmg,
> +}:
> +
> +/** A function to make a derivation from a darwin binary
> +  *
> +  * It makes the assumption that the binary comes in a ".app" or ".dmg".

https://github.com/NixOS/nixpkgs/pull/244152/commits/2f85c6eed236dd0c1e523414630a6f6c481e46c7 updates the doc
