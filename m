From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: add 2.1.1
Date: Sun, 14 Feb 2021 17:18:03 +0000
Message-ID: <113103.rc575837676@nixpkgs.nixlore.dev>
In-Reply-To: <113103.patch.a01fa0276d8d@nixpkgs.nixlore.dev>
References: <113103@nixpkgs.nixlore.dev> <113103.patch.a01fa0276d8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113103#discussion_r575837676
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/sbcl/2.1.1.nix b/pkgs/development/compilers/sbcl/2.1.1.nix
> @@ -0,0 +1,114 @@
> [...]
> +  };
> +
> +  buildInputs = [texinfo];
> +
> +  patchPhase = ''
> +    echo '"${version}.nixos"' > version.lisp-expr
> +
> +    pwd

I think this is some debug output which can be revmoed.
