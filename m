From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coq propagate ocamlBuildInputs
Date: Tue, 03 May 2022 09:52:01 +0000
Message-ID: <161977.rc863626699@nixpkgs.nixlore.dev>
In-Reply-To: <161977.patch.61cf90afc6f7@nixpkgs.nixlore.dev>
References: <161977@nixpkgs.nixlore.dev> <161977.patch.61cf90afc6f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161977#discussion_r863626699
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/coq-bits/default.nix b/pkgs/development/coq-modules/coq-bits/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, mkCoqDerivation, coq, mathcomp, version ? null }:
> +{ lib, mkCoqDerivation, coq, ssreflect, mathcomp-algebra, version ? null }:

It looks to me like ssreflect isn't used anymore, so it shouldn't need to be listed here.
