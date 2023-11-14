From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] salmon: init at 1.10.2
Date: Tue, 14 Nov 2023 22:24:03 +0000
Message-ID: <253179.rc1393383509@nixpkgs.nixlore.dev>
In-Reply-To: <253179.patch.1fb2ef092cbb@nixpkgs.nixlore.dev>
References: <253179@nixpkgs.nixlore.dev> <253179.patch.1fb2ef092cbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253179#discussion_r1393383509
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libgff/package.nix b/pkgs/by-name/li/libgff/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    This is an attempt to perform a simple "libraryfication" of the GFF/GTF
> +    parsing code that is used in GFFRead codebase. There are not many (any?)
> +    relatively lightweight GTF/GFF parsers exposing a C++ interface, and the
> +    goal of this library is to provide this functionality without the necessity
> +    of drawing in a heavy-weight dependency like SeqAn. Note: This library
> +    draws directly from the code in GFFRead and GCLib, and exists primarily to
> +    remove functionality (and hence code) that is unnecessary for our
> +    downstream purposes. '';

I probably wouldn't even add the `longDescription`, but please at least indent it.
