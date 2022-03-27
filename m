From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nominatim: init at 4.0.1
Date: Sun, 27 Mar 2022 12:18:20 +0000
Message-ID: <165183.rc835898826@nixpkgs.nixlore.dev>
In-Reply-To: <165183.rc835758952@nixpkgs.nixlore.dev>
References: <165183@nixpkgs.nixlore.dev> <165183.rc835758952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165183#discussion_r835898826
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nominatim/default.nix b/pkgs/servers/nominatim/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    bzip2
> +    zlib
> +    expat
> +    boost
> +    python3
> +    python3Packages.pylint
> +    python3Packages.pytest
> +    python3Packages.behave

Disabled now since I can't get it to run tests anyway.
