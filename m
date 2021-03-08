From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytfzf: init at 1.0.0
Date: Mon, 08 Mar 2021 20:24:18 +0000
Message-ID: <115340.rc589723278@nixpkgs.nixlore.dev>
In-Reply-To: <115340.patch.9d06a6c117a7@nixpkgs.nixlore.dev>
References: <115340@nixpkgs.nixlore.dev> <115340.patch.9d06a6c117a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115340#discussion_r589723278
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ytfzf/default.nix b/pkgs/tools/misc/ytfzf/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    repo = "ytfzf";
> +    rev = "v${version}";
> +    sha256 = "09znixn8mpkxipv2x3nrfxr2i8g7y58v25qssqf092j9lh85sf9h";
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  makeFlags = [ "PREFIX=$(out)" ];

```suggestion
  makeFlags = [ "PREFIX=${placeholder "out"}" ];
```
