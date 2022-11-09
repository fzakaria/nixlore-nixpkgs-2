From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marksman: init at 2022-12-28
Date: Wed, 09 Nov 2022 18:21:16 +0000
Message-ID: <193682.rc1018275932@nixpkgs.nixlore.dev>
In-Reply-To: <193682.patch.b918af263b69@nixpkgs.nixlore.dev>
References: <193682@nixpkgs.nixlore.dev> <193682.patch.b918af263b69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193682#discussion_r1018275932
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/marksman/default.nix b/pkgs/development/tools/marksman/default.nix
> @@ -0,0 +1,50 @@
> +{ lib
> +, fetchFromGitHub
> +, buildDotnetModule
> +, dotnetCorePackages
> +}:
> +
> +buildDotnetModule rec {

Nit: If possible, it would really be better to use the new [recursive attributes feature of `mkDerivation`](https://nixos.org/manual/nixpkgs/stable/#idm140737319947216), but I don't know if `buildDotnetModule` supports that yet.
