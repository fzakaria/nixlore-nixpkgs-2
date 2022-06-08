From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] docs: expand explanation of patchShebangs hook
Date: Wed, 08 Jun 2022 12:33:18 +0000
Message-ID: <121015.rc892301321@nixpkgs.nixlore.dev>
In-Reply-To: <121015.rc892229923@nixpkgs.nixlore.dev>
References: <121015@nixpkgs.nixlore.dev> <121015.rc892229923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121015#discussion_r892301321
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -945,7 +945,70 @@ This runs the strip command on installed binaries and libraries. This removes un
> [...]
> +
> +::: note
> +The [generic builder][generic-builder] populates `PATH` from inputs of the derivation.
> +:::
> +
> +[generic-builder]: https://github.com/NixOS/nixpkgs/blob/19d4f7dc485f74109bd66ef74231285ff797a823/pkgs/stdenv/generic/builder.sh
> +
> +#### Invocation

Or maybe even “Manual invocation”
