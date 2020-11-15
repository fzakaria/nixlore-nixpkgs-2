From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flatbuffers: init at 1.12.0
Date: Sun, 15 Nov 2020 22:15:42 +0000
Message-ID: <103554.rc523821818@nixpkgs.nixlore.dev>
In-Reply-To: <103554.rc522930496@nixpkgs.nixlore.dev>
References: <103554@nixpkgs.nixlore.dev> <103554.rc522930496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103554#discussion_r523821818
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flatbuffers/default.nix b/pkgs/development/python-modules/flatbuffers/default.nix
> @@ -0,0 +1,20 @@
> +{ stdenv
> +, buildPythonPackage
> +, pkgs
> +}:
> +
> +let
> +  flatbuf = pkgs.flatbuffers;

For this to work, we have to be explicit about what we're passing to the derivation in `pkgs/top-level/python-packages.nix`. This should be resolved in the latest commit.
