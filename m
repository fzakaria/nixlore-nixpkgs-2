From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gobject-introspection: support cross-compilation
Date: Sun, 05 Jun 2022 21:25:51 +0000
Message-ID: <176464.rc889738797@nixpkgs.nixlore.dev>
In-Reply-To: <176464.patch.163ffce31d78@nixpkgs.nixlore.dev>
References: <176464@nixpkgs.nixlore.dev> <176464.patch.163ffce31d78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176464#discussion_r889738797
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/prelink/default.nix b/pkgs/development/tools/misc/prelink/default.nix
> @@ -1,20 +1,37 @@
> [...]
> +    libelf libiberty
>    ];
>  
> -  src = fetchurl {
> -    url = "https://people.redhat.com/jakub/prelink/prelink-${version}.tar.bz2";
> -    sha256 = "1w20f6ilqrz8ca51qhrn1n13h7q1r34k09g33d6l2vwvbrhcffb3";
> -  };
> +  # There are some failures to investigate

```suggestion
  # TODO: There are some failures to investigate
```
