From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] foomatic-db ppd files
Date: Tue, 01 Nov 2022 06:13:18 +0000
Message-ID: <133537.rc1010101275@nixpkgs.nixlore.dev>
In-Reply-To: <133537.patch.cd4c8d63f569@nixpkgs.nixlore.dev>
References: <133537@nixpkgs.nixlore.dev> <133537.patch.cd4c8d63f569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133537#discussion_r1010101275
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/foomatic-db-engine/default.nix b/pkgs/misc/cups/drivers/foomatic-db-engine/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +  # they might add or enhance some funcionality:
> +  # cups cups-filters curl netcat-gnu samba wget
> +
> +  nativeBuildInputs = [ autoconf automake file makeWrapper ];
> +  # The following package would be "found"
> +  # by the configure script if available,
> +  # it might improve something in the final package:
> +  # a2ps ghostscript

What do you mean by "improve something"? You noticed the configure script looks for these commands, but you didn't understand what's the usage of the configure script / make files with these commands?
