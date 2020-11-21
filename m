From: "georgewhewell" <georgewhewell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pyro-ppl: fix build, unmark as broken
Date: Sat, 21 Nov 2020 23:32:10 +0000
Message-ID: <104269.rc528256274@nixpkgs.nixlore.dev>
In-Reply-To: <104269.rc528037424@nixpkgs.nixlore.dev>
References: <104269@nixpkgs.nixlore.dev> <104269.rc528037424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104269#discussion_r528256274
X-GitHub-Login: georgewhewell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyro-ppl/default.nix b/pkgs/development/python-modules/pyro-ppl/default.nix
> @@ -1,15 +1,16 @@
>  { buildPythonPackage, fetchPypi, lib, pytorch, contextlib2
> -, graphviz, networkx, six, opt-einsum, tqdm }:
> +, graphviz, networkx, six, opt-einsum, tqdm, pyro-api }:

applied
