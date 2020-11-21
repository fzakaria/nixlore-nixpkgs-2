From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.psycopg2cffi: init at 2.8.1
Date: Sat, 21 Nov 2020 07:40:45 +0000
Message-ID: <104439.rc528129129@nixpkgs.nixlore.dev>
In-Reply-To: <104439.patch.2e169e744d49@nixpkgs.nixlore.dev>
References: <104439@nixpkgs.nixlore.dev> <104439.patch.2e169e744d49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104439#discussion_r528129129
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/psycopg2cffi/default.nix b/pkgs/development/python-modules/psycopg2cffi/default.nix
> @@ -0,0 +1,28 @@
> +{ buildPythonPackage, cffi, fetchFromGitHub, lib, postgresql, pytest, six }:
> +
> +buildPythonPackage rec {
> +  pname = "psycopg2cffi";
> +  version = "2.8.1";
> +
> +  src = fetchFromGitHub {

maybe worth adding a comment that this is a fork
