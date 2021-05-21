From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] add vim plugins
Date: Fri, 21 May 2021 23:26:56 +0000
Message-ID: <123920.rc637296190@nixpkgs.nixlore.dev>
In-Reply-To: <123920.patch.6187a1f53b75@nixpkgs.nixlore.dev>
References: <123920@nixpkgs.nixlore.dev> <123920.patch.6187a1f53b75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123920#discussion_r637296190
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
> @@ -5661,7 +5745,7 @@ final: prev:
>        owner = "flazz";
>        repo = "vim-colorschemes";
>        rev = "fd8f122cef604330c96a6a6e434682dbdfb878c9";
> -      sha256 = "1cg8q7w0vgl73aw1b9zz0zh5vw5d2pm8pm54fhfzva4azg56f416";
> +      sha256 = "0kpsf6j20fgblc8vhqn7ymr52v2d1h52vc7rbxmxfwdm80nvv3g5";

this doesn't seem to be right
```
hash mismatch in fixed-output derivation '/nix/store/2r0hrjgnhb8nyf5zh0gn8xwyqxazrg9f-source':
  wanted: sha256:0kpsf6j20fgblc8vhqn7ymr52v2d1h52vc7rbxmxfwdm80nvv3g5
  got:    sha256:1cg8q7w0vgl73aw1b9zz0zh5vw5d2pm8pm54fhfzva4azg56f416
```
