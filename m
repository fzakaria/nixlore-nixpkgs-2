From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scas: init at 0.4.6
Date: Wed, 29 Jul 2020 14:43:14 +0000
Message-ID: <94165.rc462354646@nixpkgs.nixlore.dev>
In-Reply-To: <94165.patch.a05e80920511@nixpkgs.nixlore.dev>
References: <94165@nixpkgs.nixlore.dev> <94165.patch.a05e80920511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94165#discussion_r462354646
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/scas/default.nix b/pkgs/development/compilers/scas/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  };
> +  nativeBuildInputs = [ cmake ];
> +  installTargets = [ "install" ];
> +  hardeningDisable = [ "format" ];
> +    meta = with stdenv.lib; {
> +    homepage    = "https://knightos.org/";
> +    description = "Assembler and linker for the Z80.";
> +    license     = licenses.free;

```suggestion
    license     = licenses.mit;
```
