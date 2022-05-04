From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Samuela/jupyter stuff
Date: Wed, 04 May 2022 20:16:33 +0000
Message-ID: <171563.rc865313826@nixpkgs.nixlore.dev>
In-Reply-To: <171563.rc865289990@nixpkgs.nixlore.dev>
References: <171563@nixpkgs.nixlore.dev> <171563.rc865289990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171563#discussion_r865313826
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nbclient/default.nix b/pkgs/development/python-modules/nbclient/default.nix
> @@ -1,27 +1,65 @@
> [...]
>  }:
>  
>  buildPythonPackage rec {
>    pname = "nbclient";
> -  version = "0.5.13";
> +  version = "0.6.2";
> +  # As of version 0.6.2, there is both a setup.py and pyproject.toml. However,
> +  # the pyproject.toml does not appear to be the main entry point.

maybe but this is already a source of confusion without the comment as evidenced in other reviews: https://github.com/NixOS/nixpkgs/pull/171563#discussion_r865310873 😜

I was also confused by this when I first read the code!
