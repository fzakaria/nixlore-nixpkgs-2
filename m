From: "rgrunbla" <rgrunbla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netevent: init at 20201018
Date: Thu, 22 Oct 2020 11:01:52 +0000
Message-ID: <101019.rc510071614@nixpkgs.nixlore.dev>
In-Reply-To: <101019.rc507226735@nixpkgs.nixlore.dev>
References: <101019@nixpkgs.nixlore.dev> <101019.rc507226735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101019#discussion_r510071614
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

Any comment @catern ? I'm not really sure how I should proceed now, as it's my first package request i there, and because the points you made are good, but at the same time I'm not sure they can be addressed by the package management. Do you think I should resolve the conversation? Do I have to wait for more reviews?
