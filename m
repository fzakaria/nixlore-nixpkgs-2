From: "ahldr" <ahldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nimbo: init at 0.2.1
Date: Thu, 29 Apr 2021 12:28:22 +0000
Message-ID: <121061.rc623003993@nixpkgs.nixlore.dev>
In-Reply-To: <121061.rc622619288@nixpkgs.nixlore.dev>
References: <121061@nixpkgs.nixlore.dev> <121061.rc622619288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121061#discussion_r623003993
X-GitHub-Login: ahldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nimbo/default.nix b/pkgs/development/python-modules/nimbo/default.nix
> @@ -0,0 +1,36 @@
> +{ lib, fetchFromGitHub, python3, awscli }:
> +
> +python3.pkgs.buildPythonApplication rec {

This is a python application and is called from `all-packages.nix`, I don't know if I can use this style of arguments unless it's called from `python-packages.nix`?
