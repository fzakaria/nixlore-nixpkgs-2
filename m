From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.reason-native: init 2020-07-18-a33f152
Date: Thu, 03 Jun 2021 09:31:22 +0000
Message-ID: <125427.rc644639810@nixpkgs.nixlore.dev>
In-Reply-To: <125427.rc644514815@nixpkgs.nixlore.dev>
References: <125427@nixpkgs.nixlore.dev> <125427.rc644514815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125427#discussion_r644639810
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/reason-native/default.nix b/pkgs/development/ocaml-modules/reason-native/default.nix
> @@ -0,0 +1,183 @@
> +{ lib, fetchFromGitHub, buildDunePackage, ocamlPackages }:
> +
> +let
> +  shared = {
> +    version = "a33f152";

Thanks. Done.
