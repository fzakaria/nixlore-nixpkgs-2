From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Small updates
Date: Wed, 10 Feb 2021 15:36:09 +0000
Message-ID: <112662.rc573832195@nixpkgs.nixlore.dev>
In-Reply-To: <112662.patch.c2e7f9ad61f6@nixpkgs.nixlore.dev>
References: <112662@nixpkgs.nixlore.dev> <112662.patch.c2e7f9ad61f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112662#discussion_r573832195
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/wbg/default.nix b/pkgs/applications/misc/wbg/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  src = fetchgit {
> +    url = "https://codeberg.org/dnkl/wbg";
> +    rev = "1b05bd80d0f40e3ba1e977002d0653f532649269";
> +    sha256 = "0i1j7aqvj0vl2ww5cvffqci1kjqjn0sw6sp2j0ljblaif6qk9asc";
> +  };
> +
> +  nativeBuildInputs = [ pkgconfig meson ninja scdoc git ];

```suggestion
  nativeBuildInputs = [ pkg-config meson ninja scdoc git ];
```
