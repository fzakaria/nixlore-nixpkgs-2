From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add aws-encryption-sdk Python Package
Date: Sat, 26 Aug 2023 16:54:35 +0000
Message-ID: <178541.rc1306488107@nixpkgs.nixlore.dev>
In-Reply-To: <178541.patch.02cc880a0ccc@nixpkgs.nixlore.dev>
References: <178541@nixpkgs.nixlore.dev> <178541.patch.02cc880a0ccc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178541#discussion_r1306488107
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aws-encryption-sdk/default.nix b/pkgs/development/python-modules/aws-encryption-sdk/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +, pytest-mock
> +, mock
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "aws-encryption-sdk";
> +  version = "3.1.1";
> +

```suggestion
  format = "setuptools";

```
