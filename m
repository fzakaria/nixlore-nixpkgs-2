From: "equill" <equill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: add 2.1.1
Date: Sun, 14 Feb 2021 17:27:19 +0000
Message-ID: <113103.rc575838843@nixpkgs.nixlore.dev>
In-Reply-To: <113103.rc575837676@nixpkgs.nixlore.dev>
References: <113103@nixpkgs.nixlore.dev> <113103.rc575837676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113103#discussion_r575838843
X-GitHub-Login: equill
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

That's entirely possible. I'm new to this codebase, so I restricted my own changes to the version number and checksum.
I'll try removing that, and see whether the maintainers object.
