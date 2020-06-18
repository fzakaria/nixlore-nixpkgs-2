From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cadical: 1.2.1 -> 1.3.0
Date: Thu, 18 Jun 2020 17:27:25 +0000
Message-ID: <90491.rc442388095@nixpkgs.nixlore.dev>
In-Reply-To: <90491.patch.d6c90aea17d2@nixpkgs.nixlore.dev>
References: <90491@nixpkgs.nixlore.dev> <90491.patch.d6c90aea17d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90491#discussion_r442388095
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/cadical/default.nix b/pkgs/applications/science/logic/cadical/default.nix
> @@ -2,13 +2,13 @@
> [...]
>      owner = "arminbiere";
>      repo = "cadical";
>      rev = "rel-${version}";
> -    sha256 = "1a66xkw42ad330fvw8i0sawrmg913m8wrq5c85lw5qandkwvxdi6";
> +    sha256 = "05lvnvapjawgkky38xknb9lgaliiwan4kggmb9yggl4ifpjrh8qf";
>    };
>  
>    dontAddPrefix = true;

```suggestion
  doCheck = true;
  dontAddPrefix = true;

```

Running tests seems to be pretty fast, maybe you can enable them so that any future regressions can be caught?
