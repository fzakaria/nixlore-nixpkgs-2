From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add md4c, pymd4c and mdpo packages
Date: Tue, 03 Nov 2020 22:05:05 +0000
Message-ID: <102668.rc516982632@nixpkgs.nixlore.dev>
In-Reply-To: <102668.patch.536cb7e40563@nixpkgs.nixlore.dev>
References: <102668@nixpkgs.nixlore.dev> <102668.patch.536cb7e40563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102668#discussion_r516982632
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mdpo/default.nix b/pkgs/development/python-modules/mdpo/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +, fetchPypi
> +, polib
> +, pymd4c
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "mdpo";
> +  version = "0.2.36";

```suggestion
  version = "0.2.36";

```
