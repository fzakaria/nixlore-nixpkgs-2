From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gruvbox-dark-gtk: init at 1.0.1, gruvbox-dark-icons-gtk: init at 1.0.0
Date: Tue, 26 Jan 2021 14:04:41 +0000
Message-ID: <109585.rc564533708@nixpkgs.nixlore.dev>
In-Reply-To: <109585.patch.6c1035033f59@nixpkgs.nixlore.dev>
References: <109585@nixpkgs.nixlore.dev> <109585.patch.6c1035033f59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109585#discussion_r564533708
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/gruvbox-dark-icons-gtk/default.nix b/pkgs/data/icons/gruvbox-dark-icons-gtk/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "jmattheis";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1fks2rrrb62ybzn8gqan5swcgksrb579vk37bx4xpwkc552dz2z2";
> +  };
> +

Add the new dependencies.

```suggestion

  nativeBuildInputs = [ gtk3 ];

  propagatedBuildInputs = [ breeze-icons gnome-icon-theme hicolor-icon-theme ];
```
