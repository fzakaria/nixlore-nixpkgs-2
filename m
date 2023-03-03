From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.openaiauth: init at 0.3.2
Date: Fri, 03 Mar 2023 14:24:29 +0000
Message-ID: <217725.rc1124526208@nixpkgs.nixlore.dev>
In-Reply-To: <217725.patch.6a1da3b21ac5@nixpkgs.nixlore.dev>
References: <217725@nixpkgs.nixlore.dev> <217725.patch.6a1da3b21ac5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217725#discussion_r1124526208
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openaiauth/default.nix b/pkgs/development/python-modules/openaiauth/default.nix
> @@ -0,0 +1,24 @@
> +{ buildPythonPackage, fetchPypi, setuptools, requests, lib }:
> +
> +buildPythonPackage rec {
> +  pname = "OpenAIAuth";

The `pname` should be [normalized](https://nixos.org/manual/nixpkgs/stable/#contributing) according to PEP-503.

```suggestion
  pname = "openaiauth";
```
