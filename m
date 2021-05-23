From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.angr: 9.0.6885 -> 9.0.7491
Date: Sun, 23 May 2021 23:06:12 +0000
Message-ID: <123838.rc637613649@nixpkgs.nixlore.dev>
In-Reply-To: <123838.rc636555244@nixpkgs.nixlore.dev>
References: <123838@nixpkgs.nixlore.dev> <123838.rc636555244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123838#discussion_r637613649
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysmt/default.nix b/pkgs/development/python-modules/pysmt/default.nix
> @@ -1,28 +1,21 @@
> [...]
> +, fetchPypi
>  }:
>  
>  buildPythonPackage rec {
>    pname = "pysmt";
> -  version = "0.9.0";
> +  version = "0.9.1.dev132";
> +  format = "wheel";

Yes, I will.

Request for tags: https://github.com/pysmt/pysmt/issues/693
