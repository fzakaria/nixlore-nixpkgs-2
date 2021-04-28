From: "jozuas" <jozuas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nimbo: init at 0.2.1
Date: Wed, 28 Apr 2021 19:53:19 +0000
Message-ID: <121061.rc622491470@nixpkgs.nixlore.dev>
In-Reply-To: <121061@nixpkgs.nixlore.dev>
References: <121061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121061#discussion_r622491470
X-GitHub-Login: jozuas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nimbo/default.nix b/pkgs/development/python-modules/nimbo/default.nix
> @@ -0,0 +1,29 @@
> +{ lib, python3Packages, fetchFromGitHub, awscli }:
> +
> +with python3Packages;
> +
> +buildPythonApplication rec {
> +  pname = "nimbo";
> +  version = "0.2.2";

Use version "0.2.1" for now
