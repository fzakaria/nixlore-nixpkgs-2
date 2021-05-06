From: "kristoff3r" <kristoff3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pwntools: add bash completions
Date: Thu, 06 May 2021 15:55:33 +0000
Message-ID: <121907.rc627549685@nixpkgs.nixlore.dev>
In-Reply-To: <121907.rc627535214@nixpkgs.nixlore.dev>
References: <121907@nixpkgs.nixlore.dev> <121907.rc627535214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121907#discussion_r627549685
X-GitHub-Login: kristoff3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pwntools/default.nix b/pkgs/development/python-modules/pwntools/default.nix
> @@ -2,9 +2,7 @@
>  , buildPythonPackage
>  , debugger
>  , fetchPypi
> -, isPy3k
>  , Mako
> -, makeWrapper

According to https://nixos.org/manual/nixpkgs/stable/#ssec-stdenv-functions it seems to be included in the standard build environment, but I've also seen a lot of places import it manually so I don't if that was always the case. In this case it wasn't even given to `nativeBuildInputs`, which is why the PR review bot detected it as dead code.
