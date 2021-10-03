From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] black: Disable failing tests on Darwin
Date: Sun, 03 Oct 2021 19:39:39 +0000
Message-ID: <130785.rc720876852@nixpkgs.nixlore.dev>
In-Reply-To: <130785.rc720718285@nixpkgs.nixlore.dev>
References: <130785@nixpkgs.nixlore.dev> <130785.rc720718285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130785#discussion_r720876852
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/black/default.nix b/pkgs/development/python-modules/black/default.nix
> @@ -54,6 +54,8 @@ buildPythonPackage rec {
>    ] ++ lib.optionals stdenv.isDarwin [
>      # fails on darwin
>      "test_expression_diff"
> +    "test_bpo_2142_workaround"

Apologies for forgetting all about this.
