From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restream: init at 1.1
Date: Tue, 27 Apr 2021 23:37:46 +0000
Message-ID: <120596.rc621696307@nixpkgs.nixlore.dev>
In-Reply-To: <120596@nixpkgs.nixlore.dev>
References: <120596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120596#discussion_r621696307
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/remarkable/reStream/default.nix b/pkgs/applications/misc/remarkable/reStream/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +    mkdir -p $out/{bin,share}
> +
> +    # copy the reMarkable ARM binary to the output directory
> +    cp ${src}/restream.arm.static $out/share
> +
> +    # copy the client script to the output directory
> +    cp ${src}/reStream.sh $out/bin/reStream

In the AUR, the executable has a different name: https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=restream-git
Also, `install` is better here.
