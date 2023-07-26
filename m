From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] auditok: init at 0.2.0
Date: Wed, 26 Jul 2023 08:38:42 +0000
Message-ID: <209430.rc1274574715@nixpkgs.nixlore.dev>
In-Reply-To: <209430.patch.b56a886ad598@nixpkgs.nixlore.dev>
References: <209430@nixpkgs.nixlore.dev> <209430.patch.b56a886ad598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209430#discussion_r1274574715
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/auditok/default.nix b/pkgs/development/python-modules/auditok/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "auditok";
> +  version = "0.2.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;

Don't inherit `pname`.

Justification: https://github.com/nix-community/nixpkgs-lint/issues/21
