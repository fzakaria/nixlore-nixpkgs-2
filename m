From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mathlibtools: fix build
Date: Thu, 04 Nov 2021 22:25:08 +0000
Message-ID: <144633.rc743245143@nixpkgs.nixlore.dev>
In-Reply-To: <144633.patch.8fff75df4987@nixpkgs.nixlore.dev>
References: <144633@nixpkgs.nixlore.dev> <144633.patch.8fff75df4987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144633#discussion_r743245143
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mathlibtools/default.nix b/pkgs/development/python-modules/mathlibtools/default.nix
> @@ -11,7 +11,7 @@ buildPythonPackage rec {
>    };
>  
>    propagatedBuildInputs = [
> -    PyGithub GitPython toml click tqdm paramiko networkx pydot pyyaml
> +    PyGithub GitPython toml click tqdm paramiko networkx pydot pyyaml atomicwrites

paramiko can be removed.

https://github.com/leanprover-community/mathlib-tools/commit/0eec4cc1cd7057e79f15b3815392352f15487ecc#diff-60f61ab7a8d1910d86d9fda2261620314edcae5894d5aaa236b821c7256badd7
