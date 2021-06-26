From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] move linux packages out of all-packages
Date: Sat, 26 Jun 2021 06:43:30 +0000
Message-ID: <128134.rc659129307@nixpkgs.nixlore.dev>
In-Reply-To: <128134.patch.c53354d1d29d@nixpkgs.nixlore.dev>
References: <128134@nixpkgs.nixlore.dev> <128134.patch.c53354d1d29d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128134#discussion_r659129307
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
> @@ -360,6 +360,19 @@
> [...]
> +          <literal>all-packages.nix</literal>, and restructured. Linux
> +          related functions and attributes now live under the
> +          <literal>pkgs.linuxKernel</literal> attribute set. The
> +          versioned <literal>linuxPackages_*</literal> package sets and
> +          kernels from <literal>pkgs</literal> are now considered
> +          deprecated, and kept for backwards compatibility only. If you
> +          want to pin the kernel package to a specific version, use one
> +          of the <literal>linuxKernel.packages.*</literal> attributes.

So they weren't deprecated after all. The suspense was killing me. Perhaps you could describe it is a move rather than a deprecation?

I don't think we need to document the existence of the compatibility aliases here. People will find out easily enough that they're deprecated because of the warnings.
