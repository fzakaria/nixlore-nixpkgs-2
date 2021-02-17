From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Package.mocket: 3.9.39 -> 3.9.40
Date: Wed, 17 Feb 2021 18:17:00 +0000
Message-ID: <113406.rc577837552@nixpkgs.nixlore.dev>
In-Reply-To: <113406.rc577751499@nixpkgs.nixlore.dev>
References: <113406@nixpkgs.nixlore.dev> <113406.rc577751499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113406#discussion_r577837552
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pook/default.nix b/pkgs/development/python-modules/pook/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +, pytestCheckHook
> +, requests
> +, xmltodict
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pook";
> +  version = "1.0.0";

Ups, I missed that. Thanks.
