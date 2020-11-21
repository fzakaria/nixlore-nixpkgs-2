From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.psycopg2cffi: init at 2.8.1
Date: Sat, 21 Nov 2020 20:26:29 +0000
Message-ID: <104439.rc528239015@nixpkgs.nixlore.dev>
In-Reply-To: <104439.rc528129129@nixpkgs.nixlore.dev>
References: <104439@nixpkgs.nixlore.dev> <104439.rc528129129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104439#discussion_r528239015
X-GitHub-Login: lovesegfault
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

Done!
