From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ratarmount: init at 0.14.0
Date: Sat, 16 Sep 2023 17:21:23 +0000
Message-ID: <253711.rc1327987694@nixpkgs.nixlore.dev>
In-Reply-To: <253711.patch.25c3d229c7c6@nixpkgs.nixlore.dev>
References: <253711@nixpkgs.nixlore.dev> <253711.patch.25c3d229c7c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253711#discussion_r1327987694
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rapidgzip/default.nix b/pkgs/development/python-modules/rapidgzip/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +, isPy3k
> +, nasm
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "rapidgzip";
> +  version = "0.10.3";
> +

```suggestion
  format = "setuptools";

```
