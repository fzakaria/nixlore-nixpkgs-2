From: "catern" <catern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netevent: init at 20201018
Date: Sun, 18 Oct 2020 22:26:00 +0000
Message-ID: <101019.rc507226735@nixpkgs.nixlore.dev>
In-Reply-To: <101019.patch.329c968e50a1@nixpkgs.nixlore.dev>
References: <101019@nixpkgs.nixlore.dev> <101019.patch.329c968e50a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101019#discussion_r507226735
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/netevent/default.nix b/pkgs/tools/inputmethods/netevent/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    mv netevent $out/bin/
> +
> +    mkdir -p $man/share/man/man1
> +    mv doc/netevent.1 $man/share/man/man1/netevent.1
> +
> +    mkdir -p $doc/share/doc/netevent
> +    cp doc/netevent.rst $doc/share/doc/netevent/netevent.rst
> +  '';

This all seems unnecessary, seems to be done by the package itself if you set --prefix appropriately in configure.
