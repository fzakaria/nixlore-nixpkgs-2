From: "rgrunbla" <rgrunbla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netevent: init at 20201018
Date: Mon, 19 Oct 2020 07:10:19 +0000
Message-ID: <101019.rc507519256@nixpkgs.nixlore.dev>
In-Reply-To: <101019.rc507226735@nixpkgs.nixlore.dev>
References: <101019@nixpkgs.nixlore.dev> <101019.rc507226735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101019#discussion_r507519256
X-GitHub-Login: rgrunbla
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

When setting the --prefix in the configure (which is not a classical configure), the data does not end up in the good directory, so I choose to do it manually.
