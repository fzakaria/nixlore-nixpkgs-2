From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] [WIP] Lomiri DE
Date: Mon, 05 Apr 2021 22:50:30 +0000
Message-ID: <108366.rc607378639@nixpkgs.nixlore.dev>
In-Reply-To: <108366.patch.10ee05ba3eaf@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev> <108366.patch.10ee05ba3eaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366#discussion_r607378639
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/accountsservice/0.6.42.nix b/pkgs/development/libraries/accountsservice/0.6.42.nix
> @@ -0,0 +1,88 @@
> [...]
> +    ("${ubuntu-patches}/patches/CVE-2018-14036.patch")
> +
> +    (
> +      fetchpatch {
> +        url = "https://raw.githubusercontent.com/NixOS/nixpkgs/755be7ef793cd29394d821e72656ac0276ea1c9b/pkgs/development/libraries/accountsservice/no-create-dirs.patch";
> +        sha256 = "1rk2kyk49jk0bk14qv1l48vnqbxi4ykb2wmhy8i4j0gcdyi8lzqx";
> +      }
> +    )

```suggestion
    (fetchpatch {
      url = "https://raw.githubusercontent.com/NixOS/nixpkgs/755be7ef793cd29394d821e72656ac0276ea1c9b/pkgs/development/libraries/accountsservice/no-create-dirs.patch";
      sha256 = "1rk2kyk49jk0bk14qv1l48vnqbxi4ykb2wmhy8i4j0gcdyi8lzqx";
    })
```
