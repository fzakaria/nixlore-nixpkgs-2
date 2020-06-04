From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.skein: init at 0.8.0
Date: Thu, 04 Jun 2020 19:29:18 +0000
Message-ID: <89099.rc435499731@nixpkgs.nixlore.dev>
In-Reply-To: <89099.patch.a5bdbb895d9c@nixpkgs.nixlore.dev>
References: <89099@nixpkgs.nixlore.dev> <89099.patch.a5bdbb895d9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89099#discussion_r435499731
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skein/default.nix b/pkgs/development/python-modules/skein/default.nix
> @@ -0,0 +1,36 @@
> +{ buildPythonPackage
> +, callPackage
> +, fetchPypi
> +, jre
> +, lib
> +, pythonPackages
> +, stdenv
> +}:

```suggestion
}:

```
