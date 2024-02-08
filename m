From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Add mdformat plugins
Date: Thu, 08 Feb 2024 00:12:12 +0000
Message-ID: <241266.rc1482260609@nixpkgs.nixlore.dev>
In-Reply-To: <241266.patch.e24030071b8a@nixpkgs.nixlore.dev>
References: <241266@nixpkgs.nixlore.dev> <241266.patch.e24030071b8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241266#discussion_r1482260609
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mdformat-admon/default.nix b/pkgs/development/python-modules/mdformat-admon/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +, fetchFromGitHub
> +, mdformat
> +, python3
> +, pythonOlder
> +}:
> +
> +let
> +  python = python3.override {

This is not okay inside of `pythonPackages`.
