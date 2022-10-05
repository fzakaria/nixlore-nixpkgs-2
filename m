From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guestfs-tools: init at 1.48.2
Date: Wed, 05 Oct 2022 20:59:46 +0000
Message-ID: <194457.rc988349049@nixpkgs.nixlore.dev>
In-Reply-To: <194457.rc988339945@nixpkgs.nixlore.dev>
References: <194457@nixpkgs.nixlore.dev> <194457.rc988339945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194457#discussion_r988349049
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/guestfs-tools/default.nix b/pkgs/tools/virtualization/guestfs-tools/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +    hivex
> +    jansson
> +    libguestfs
> +    libvirt
> +    libxml2
> +    ncurses.dev
> +    pcre2.dev
> +    xz.dev

Yeah. This allows the final derivation to be smaller by not linking the unnecessary binaries/manual/etc that are included in those tools.
