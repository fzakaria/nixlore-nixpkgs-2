From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SerAPI + Alectryon
Date: Tue, 17 Aug 2021 15:40:11 +0000
Message-ID: <134454.rc690493721@nixpkgs.nixlore.dev>
In-Reply-To: <134454.rc690470231@nixpkgs.nixlore.dev>
References: <134454@nixpkgs.nixlore.dev> <134454.rc690470231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134454#discussion_r690493721
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/serapi/default.nix b/pkgs/development/coq-modules/serapi/default.nix
> @@ -0,0 +1,72 @@
> +{ lib, fetchzip, mkCoqDerivation, coq, version ? null }:
> +
> +let
> +  ocamlPackages =
> +    coq.ocamlPackages.overrideScope'
> +      (self: super: {
> +        ppxlib = super.ppxlib.override { version = "0.15.0"; };

@sternenseemann If you don't mind, could you push a commit with your suggested changes? It might take me a while to figure out how to apply them by myself. Thanks!
