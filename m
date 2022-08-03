From: "twz123" <twz123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] guestfs-tools: init at 1.48.2
Date: Wed, 03 Aug 2022 15:49:44 +0000
Message-ID: <185029.rc936828535@nixpkgs.nixlore.dev>
In-Reply-To: <185029.patch.4a086f2e10c2@nixpkgs.nixlore.dev>
References: <185029@nixpkgs.nixlore.dev> <185029.patch.4a086f2e10c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185029#discussion_r936828535
X-GitHub-Login: twz123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/guestfs-tools/default.nix b/pkgs/development/tools/guestfs-tools/default.nix
> @@ -0,0 +1,116 @@
> [...]
> +, ncurses
> +, pcre2
> +, xz
> +, hivex
> +, libguestfs
> +, guestfs-tools
> +, callPackage
> +, appliance ? null

That's a direct adaption of how things are done in libguestfs. Maybe there are better solutions? I'm especially not fond of the explicit overrides for the tests.
