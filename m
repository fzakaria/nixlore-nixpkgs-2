From: "anhdle14" <anhdle14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] checkov: init at 1.0.674
Date: Mon, 28 Dec 2020 02:03:39 +0000
Message-ID: <107028.rc549190852@nixpkgs.nixlore.dev>
In-Reply-To: <107028.rc548920537@nixpkgs.nixlore.dev>
References: <107028@nixpkgs.nixlore.dev> <107028.rc548920537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107028#discussion_r549190852
X-GitHub-Login: anhdle14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bc-python-hcl2/default.nix b/pkgs/development/python-modules/bc-python-hcl2/default.nix
> @@ -0,0 +1,45 @@
> +{ lib, buildPythonPackage, fetchPypi, nose }:
> +
> +let
> +  lark-parser = buildPythonPackage rec {
> +    pname = "lark-parser";

bc-python-hcl2 doesn't work with lark-parser from Nix Store. Should I add a `python-modules/lark-parser/0.7.8.nix` ?
