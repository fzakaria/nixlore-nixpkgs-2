From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiowinreg: 0.0.5 -> 0.0.6
Date: Tue, 27 Jul 2021 08:00:21 +0000
Message-ID: <131613.rc677213129@nixpkgs.nixlore.dev>
In-Reply-To: <131613.patch.3c47d946980b@nixpkgs.nixlore.dev>
References: <131613@nixpkgs.nixlore.dev> <131613.patch.3c47d946980b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131613#discussion_r677213129
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiowinreg/default.nix b/pkgs/development/python-modules/aiowinreg/default.nix
> @@ -3,23 +3,28 @@
> [...]
>      inherit pname version;
> -    sha256 = "096663ec3db35fdc7ccc1c2d0d64a11cf64f4baa48955088e42b6a649ce418a5";
> +    sha256 = "0h0r9xrz1n8y75f2p21f7phqrlpsymyiipmgzr0lj591irzjmjjy";
>    };
>  
> -  propagatedBuildInputs = [ winacl ];
> +  propagatedBuildInputs = [
> +    prompt_toolkit

in staging is a PR which changes this to prompt-toolkit.
