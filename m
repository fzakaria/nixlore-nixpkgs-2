From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] writeShellApplication: init
Date: Tue, 12 Oct 2021 19:42:43 +0000
Message-ID: <141400.rc727438614@nixpkgs.nixlore.dev>
In-Reply-To: <141400.patch.0e4f04b74c3e@nixpkgs.nixlore.dev>
References: <141400@nixpkgs.nixlore.dev> <141400.patch.0e4f04b74c3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141400#discussion_r727438614
X-GitHub-Login: andir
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

maybe call it runtime dependencies and ensure that it is for the runtime architecture in the cross compile case?
