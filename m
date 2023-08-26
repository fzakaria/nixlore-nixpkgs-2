From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] media-types: init at 10.1.0
Date: Sat, 26 Aug 2023 22:49:06 +0000
Message-ID: <203433.rc1306573831@nixpkgs.nixlore.dev>
In-Reply-To: <203433.patch.6e954eab88ff@nixpkgs.nixlore.dev>
References: <203433@nixpkgs.nixlore.dev> <203433.patch.6e954eab88ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203433#discussion_r1306573831
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/media-types/default.nix b/pkgs/data/misc/media-types/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +      -e '/chemical\/x-chemdraw\t.*/d' \
> +      -e '/chemical\/x-cif\t.*/d' \
> +      -e '/chemical\/x-cml\t.*/d' \
> +      -e '/chemical\/x-ncbi-asn1-spec\t.*/d' \
> +      -e '/chemical\/x-pdb\t.*/d' \
> +      -e '/image\/x-jg\t.*/d' \
> +      -e '/text\/x-csh\t.*/d' \
> +      -e '/text\/x-sh\t.*/d'

...or this one. Even with the test because ofborg is not displaying them as hard failures in red.
