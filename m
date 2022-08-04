From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] pynitrokey: 0.4.9 -> 0.4.26
Date: Thu, 04 Aug 2022 13:01:44 +0000
Message-ID: <183099.rc937753084@nixpkgs.nixlore.dev>
In-Reply-To: <183099.rc937156951@nixpkgs.nixlore.dev>
References: <183099@nixpkgs.nixlore.dev> <183099.rc937156951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183099#discussion_r937753084
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spsdk/default.nix b/pkgs/development/python-modules/spsdk/default.nix
> @@ -0,0 +1,123 @@
> [...]
> +, openssl
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "spsdk";
> +  version = "1.6.3";
> +
> +  # pypi does not include tests (https://github.com/NXPmicro/spsdk/issues/37)

That is so standard in python packages that it isn't worth a comment
