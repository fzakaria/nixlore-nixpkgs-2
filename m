From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mathlibtools: fix build
Date: Thu, 04 Nov 2021 22:31:49 +0000
Message-ID: <144633.rc743248165@nixpkgs.nixlore.dev>
In-Reply-To: <144633.rc743245143@nixpkgs.nixlore.dev>
References: <144633@nixpkgs.nixlore.dev> <144633.rc743245143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144633#discussion_r743248165
X-GitHub-Login: ncfavier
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

Good catch!
