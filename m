From: "benxiao" <benxiao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add fastai
Date: Mon, 13 Feb 2023 03:33:26 +0000
Message-ID: <215614.rc1103961829@nixpkgs.nixlore.dev>
In-Reply-To: <215614.rc1103667581@nixpkgs.nixlore.dev>
References: <215614@nixpkgs.nixlore.dev> <215614.rc1103667581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215614#discussion_r1103961829
X-GitHub-Login: benxiao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/execnb/default.nix b/pkgs/development/python-modules/execnb/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +, ipython
> +, pythonOlder
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "execnb";
> +  version = "0.1.4";
> +  disabled = pythonOlder "3.6";

I did a search in nixpkgs. I have seen format that is set to pyproject and setuptools. what's the difference?
