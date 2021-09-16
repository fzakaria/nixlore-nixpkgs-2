From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.me-cleaner: move to python-modules
Date: Thu, 16 Sep 2021 20:23:33 +0000
Message-ID: <138176.rc710448506@nixpkgs.nixlore.dev>
In-Reply-To: <138176.r756758139@nixpkgs.nixlore.dev>
References: <138176@nixpkgs.nixlore.dev> <138176.r756758139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138176#discussion_r710448506
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/me_cleaner/default.nix b/pkgs/development/python-modules/me_cleaner/default.nix
> @@ -0,0 +1,32 @@
> +{ lib
> +, fetchFromGitHub
> +, buildPythonPackage
> +, installShellFiles
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "me_cleaner";

```suggestion
  pname = "me-cleaner";
```

see https://nixos.org/manual/nixpkgs/stable/#contributing
