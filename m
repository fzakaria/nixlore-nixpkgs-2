From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] somebar: init at 1.0.0
Date: Fri, 29 Jul 2022 21:14:14 +0000
Message-ID: <183164.rc933621162@nixpkgs.nixlore.dev>
In-Reply-To: <183164.patch.f6c7c8ca99e0@nixpkgs.nixlore.dev>
References: <183164@nixpkgs.nixlore.dev> <183164.patch.f6c7c8ca99e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183164#discussion_r933621162
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/somebar/default.nix b/pkgs/applications/misc/somebar/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    owner = "~raphi";
> +    repo = "somebar";
> +    rev = "${version}";
> +    sha256 = "sha256-snCW7dC8JI/pg1+HLjX0JXsTzwa3akA6rLcSNgKLF0c=";
> +  };
> +
> +  buildInputs = [ pango wayland wayland-protocols ];
> +  nativeBuildInputs = [ meson ninja pkg-config ];

```suggestion
  nativeBuildInputs = [ meson ninja pkg-config ];
  buildInputs = [ pango wayland wayland-protocols ];
```
