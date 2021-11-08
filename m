From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] writeShellApplication: init
Date: Mon, 08 Nov 2021 16:17:02 +0000
Message-ID: <141400.rc744881818@nixpkgs.nixlore.dev>
In-Reply-To: <141400.rc727438614@nixpkgs.nixlore.dev>
References: <141400@nixpkgs.nixlore.dev> <141400.rc727438614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141400#discussion_r744881818
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/trivial-builders.chapter.md b/doc/builders/trivial-builders.chapter.md
> @@ -47,6 +47,28 @@ These functions write `text` to the Nix store. This is useful for creating scrip
> [...]
> +
> +For example, look at the following code:
> +
> +```nix
> +writeShellApplication {
> +  name = "show-nixos-org";
> +
> +  buildInputs = [ curl w3m ];

I think it would be better if we would use the default names for inputs like mkDerivation does.
