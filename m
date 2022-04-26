From: "seberm" <seberm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whoogle-search: create new package
Date: Tue, 26 Apr 2022 14:06:22 +0000
Message-ID: <167249.rc858758629@nixpkgs.nixlore.dev>
In-Reply-To: <167249.rc858105644@nixpkgs.nixlore.dev>
References: <167249@nixpkgs.nixlore.dev> <167249.rc858105644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167249#discussion_r858758629
X-GitHub-Login: seberm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/whoogle-search/default.nix b/pkgs/applications/networking/whoogle-search/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    idna
> +    itsdangerous
> +    jinja2
> +    markupsafe
> +    more-itertools
> +    packaging
> +    pluggy
> +    py

All unnecessary dependencies should be now removed.
