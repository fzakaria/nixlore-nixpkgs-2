From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiptop-py: init at 0.2.8
Date: Mon, 07 Nov 2022 04:07:38 +0000
Message-ID: <199076.rc1014987521@nixpkgs.nixlore.dev>
In-Reply-To: <199076.rc1014947424@nixpkgs.nixlore.dev>
References: <199076@nixpkgs.nixlore.dev> <199076.rc1014947424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199076#discussion_r1014987521
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/tiptop-py/default.nix b/pkgs/tools/system/tiptop-py/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  '';
> +
> +  pythonImportsCheck = [
> +    "tiptop"
> +  ];
> +
> +  postInstall = ''
> +    mv $out/bin/tiptop $out/bin/tiptop-py

Consistent with what?

Certainly not with other distros: the only one that packages it is AUR:

https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=tiptop-cli

and it does not call it tiptop-py.
