From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.libcst: 0.3.13 -> 0.3.17
Date: Sun, 14 Feb 2021 23:37:11 +0000
Message-ID: <113088.rc575883142@nixpkgs.nixlore.dev>
In-Reply-To: <113088.rc575771966@nixpkgs.nixlore.dev>
References: <113088@nixpkgs.nixlore.dev> <113088.rc575771966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113088#discussion_r575883142
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libcst/default.nix b/pkgs/development/python-modules/libcst/default.nix
> @@ -1,35 +1,46 @@
> [...]
>      ++ lib.optional (pythonOlder "3.7") dataclasses;
>  
> -  checkInputs = [ black isort pytestCheckHook ];
> +  checkInputs = [ black hypothesmith isort pytestCheckHook ];
> +
> +  inherit doCheck;
>  
>    # https://github.com/Instagram/LibCST/issues/346

Good catch! Thank you very much.
