From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pytmx: 3.24.0 -> 3.25.0
Date: Sun, 02 May 2021 12:40:09 +0000
Message-ID: <121485.rc624688467@nixpkgs.nixlore.dev>
In-Reply-To: <121485.patch.72d3d6756eef@nixpkgs.nixlore.dev>
References: <121485@nixpkgs.nixlore.dev> <121485.patch.72d3d6756eef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121485#discussion_r624688467
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytmx/default.nix b/pkgs/development/python-modules/pytmx/default.nix
> @@ -5,20 +5,27 @@
> [...]
>    pname = "pytmx";
> -  version = "3.24.0";
> +  version = "3.25.0";
>  
>    disabled = isPy27;
>  
>    src = fetchFromGitHub {
>      # The release was not git tagged.

https://github.com/bitcraft/pytmx/issues/147
