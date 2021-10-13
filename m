From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xstow: init on 1.0.2
Date: Wed, 13 Oct 2021 00:52:02 +0000
Message-ID: <141416.rc727617048@nixpkgs.nixlore.dev>
In-Reply-To: <141416.patch.bc21b6e58bde@nixpkgs.nixlore.dev>
References: <141416@nixpkgs.nixlore.dev> <141416.patch.bc21b6e58bde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141416#discussion_r727617048
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/xstow/default.nix b/pkgs/tools/misc/xstow/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  version = "1.0.2";
> +
> +  src = fetchurl {
> +    url = "http://downloads.sourceforge.net/sourceforge/${pname}/${pname}-${version}.tar.bz2";
> +    sha256 = "6f041f19a5d71667f6a9436d56f5a50646b6b8c055ef5ae0813dcecb35a3c6ef";
> +  };
> +
> +  confiureFlags = [ "--with-ncurses=${ncurses}" ];

```suggestion
  configureFlags = [ "--with-ncurses=${ncurses}" ];
```
