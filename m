From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guestfs-tools: init at 1.48.2
Date: Wed, 05 Oct 2022 20:47:37 +0000
Message-ID: <194457.rc988339945@nixpkgs.nixlore.dev>
In-Reply-To: <194457.patch.023d57eae762@nixpkgs.nixlore.dev>
References: <194457@nixpkgs.nixlore.dev> <194457.patch.023d57eae762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194457#discussion_r988339945
X-GitHub-Login: azahi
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

Is there a reason to explicitly specify dev outputs here? I remember someone suggested me not to do that unless really necessary in a review I had a while ago.
