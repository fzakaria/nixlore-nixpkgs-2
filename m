From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] river-tag-overlay: init at 1.0.0
Date: Tue, 20 Dec 2022 00:35:31 +0000
Message-ID: <205513.rc1052755175@nixpkgs.nixlore.dev>
In-Reply-To: <205513.patch.aba66717cf63@nixpkgs.nixlore.dev>
References: <205513@nixpkgs.nixlore.dev> <205513.patch.aba66717cf63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205513#discussion_r1052755175
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/river-tag-overlay/default.nix b/pkgs/applications/misc/river-tag-overlay/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchFromSourcehut {
> +    owner = "~leon_plickat";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-hLyXdLi/ldvwPJ1oQQsH5wgflQJuXu6vhYw/qdKAV9E=";
> +  };
> +
> +  buildInputs = [ wayland pixman pkg-config ];

nit: can you sort this
```suggestion
  buildInputs = [ pixman pkg-config wayland ];
```
