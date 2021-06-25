From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] move linux packages out of all-packages
Date: Fri, 25 Jun 2021 19:25:33 +0000
Message-ID: <128134.rc658989663@nixpkgs.nixlore.dev>
In-Reply-To: <128134.patch.c53354d1d29d@nixpkgs.nixlore.dev>
References: <128134@nixpkgs.nixlore.dev> <128134.patch.c53354d1d29d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128134#discussion_r658989663
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
> @@ -360,6 +360,19 @@
> [...]
> +        <para>
> +          The linux kernel package infrastructure was moved out of
> +          <literal>all-packages.nix</literal>, and restructured. Linux
> +          related functions and attributes now live under the
> +          <literal>pkgs.linuxKernel</literal> attribute set. The
> +          versioned <literal>linuxPackages_*</literal> package sets and
> +          kernels from <literal>pkgs</literal> are now considered
> +          deprecated, and kept for backwards compatibility only. If you

This contradicts this line elsewhere:

> While `pkgs.linuxKernel.packages` contains all available kernel packages, you may want to use one of the `pkgs.linuxPackages_*` aliases, that are kept up to date with new versions.

It can't be deprecated and recommended at the same time.
