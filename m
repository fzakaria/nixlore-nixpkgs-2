From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oil-buku: init at 0.3.2
Date: Tue, 01 Mar 2022 17:45:50 +0000
Message-ID: <160192.rc817004130@nixpkgs.nixlore.dev>
In-Reply-To: <160192.rc816965477@nixpkgs.nixlore.dev>
References: <160192@nixpkgs.nixlore.dev> <160192.rc816965477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160192#discussion_r817004130
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/oil/default.nix b/pkgs/applications/misc/oil/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    substituteInPlace src/oil --replace \
> +      "LIBDIR=/usr/local/lib/oil" "LIBDIR=${placeholder "out"}/lib"
> +
> +    substituteInPlace Makefile --replace \
> +      "LIBDIR ?= /usr/local/lib/oil" "LIBDIR ?= ${placeholder "out"}/lib" \
> +
> +    substituteInPlace Makefile --replace \
> +      "BINDIR ?= /usr/local/bin" "BINDIR ?= ${placeholder "out"}/bin"

Thx for the review, I'll do that.
