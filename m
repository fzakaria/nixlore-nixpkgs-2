From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.reason-native: init 2020-07-18-a33f152
Date: Thu, 03 Jun 2021 06:19:48 +0000
Message-ID: <125427.rc644514815@nixpkgs.nixlore.dev>
In-Reply-To: <125427.patch.a3194b32c5a8@nixpkgs.nixlore.dev>
References: <125427@nixpkgs.nixlore.dev> <125427.patch.a3194b32c5a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125427#discussion_r644514815
X-GitHub-Login: vbgl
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

Please pick a version string such that 1. you can easily extract it from the name (i.e. starts with a digit) and 2. will increase (in the `versionAtLeast` order) when you update the packages. Suggestion: `2020-07-18-a33f152`.
