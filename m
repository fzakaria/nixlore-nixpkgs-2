From: "muscaln" <muscaln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xnec2c: init at 4.4.12
Date: Sun, 11 Dec 2022 05:56:06 +0000
Message-ID: <205566.rc1045176829@nixpkgs.nixlore.dev>
In-Reply-To: <205566.patch.14fa64feb0dd@nixpkgs.nixlore.dev>
References: <205566@nixpkgs.nixlore.dev> <205566.patch.14fa64feb0dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205566#discussion_r1045176829
X-GitHub-Login: muscaln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/xnec2c/default.nix b/pkgs/applications/radio/xnec2c/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  nativeBuildInputs = [ autoreconfHook wrapGAppsHook ];
> +
> +  buildInputs = [
> +    pkg-config
> +    gtk3
> +    which
> +  ];

```suggestion
  nativeBuildInputs = [ pkg-config autoreconfHook wrapGAppsHook which ];
  buildInputs = [ gtk3 ];
```
