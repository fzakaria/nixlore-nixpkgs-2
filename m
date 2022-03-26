From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hacking: disable only failing tests
Date: Sat, 26 Mar 2022 14:27:41 +0000
Message-ID: <165437.rc835770870@nixpkgs.nixlore.dev>
In-Reply-To: <165437.rc835765549@nixpkgs.nixlore.dev>
References: <165437@nixpkgs.nixlore.dev> <165437.rc835765549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165437#discussion_r835770870
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hacking/default.nix b/pkgs/development/python-modules/hacking/default.nix
> @@ -1,13 +1,13 @@
> [...]
> +  lib,
> +  buildPythonPackage,
> +  fetchPypi,
> +  pbr,
> +  flake8,
> +  stestr,
> +  ddt,
> +  testscenarios,

will do
