From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tela-icon-theme: init at 2021-01-21
Date: Tue, 27 Apr 2021 12:39:35 +0000
Message-ID: <120660.rc621168011@nixpkgs.nixlore.dev>
In-Reply-To: <120660.patch.1975e5a3262e@nixpkgs.nixlore.dev>
References: <120660@nixpkgs.nixlore.dev> <120660.patch.1975e5a3262e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120660#discussion_r621168011
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/tela-icon-theme/default.nix b/pkgs/data/icons/tela-icon-theme/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    sha256 = "0gphy4aq2qjcg79k6rc0q5901mn3q76qhckn5vxvmypn9n3lb9ph";
> +  };
> +
> +  nativeBuildInputs = [ gtk3 ];
> +
> +  propogatedBuildInputs = [ hicolor-icon-theme ];

```suggestion
  propagatedBuildInputs = [ hicolor-icon-theme ];
```
Mistyped.
