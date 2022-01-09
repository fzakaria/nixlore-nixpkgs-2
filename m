From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setuptoolsCheckHook: deprecate
Date: Sun, 09 Jan 2022 08:39:10 +0000
Message-ID: <124002.rc780750801@nixpkgs.nixlore.dev>
In-Reply-To: <124002.patch.64e2365949fe@nixpkgs.nixlore.dev>
References: <124002@nixpkgs.nixlore.dev> <124002.patch.64e2365949fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124002#discussion_r780750801
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bootstrapped-pytest/default.nix b/pkgs/development/python-modules/bootstrapped-pytest/default.nix
> @@ -0,0 +1,147 @@
> [...]
> +, isPy27
> +, lib
> +, makeWrapper
> +, python
> +, stdenv
> +, unzip
> +
> +# python packages to take sources from

Seems like we should have an (internal) function for building/installing an environment using pip.
