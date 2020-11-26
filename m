From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add md4c, pymd4c and mdpo packages
Date: Thu, 26 Nov 2020 02:17:34 +0000
Message-ID: <102668.rc530735697@nixpkgs.nixlore.dev>
In-Reply-To: <102668.patch.536cb7e40563@nixpkgs.nixlore.dev>
References: <102668@nixpkgs.nixlore.dev> <102668.patch.536cb7e40563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102668#discussion_r530735697
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mdpo/default.nix b/pkgs/development/python-modules/mdpo/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +, pythonOlder
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "mdpo";
> +  version = "0.3.5";
> +  disabled = pythonOlder "3.6";
> +  doCheck = false;

Please add a comment why they are disabled and add a pythonImportsCheck.
