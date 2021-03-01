From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.soco: 0.21.2 -> 0.21.2
Date: Mon, 01 Mar 2021 09:48:15 +0000
Message-ID: <114723.rc584572613@nixpkgs.nixlore.dev>
In-Reply-To: <114723.patch.ee06463b2a4e@nixpkgs.nixlore.dev>
References: <114723@nixpkgs.nixlore.dev> <114723.patch.ee06463b2a4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114723#discussion_r584572613
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/soco/default.nix b/pkgs/development/python-modules/soco/default.nix
> @@ -15,42 +18,55 @@
> [...]
> -    sha256 = "0p87aw7wxgdjz0m0nqqcfvbn24hlbq1hh1zxdq2c0k2jcbmaj8zc";
> +    sha256 = "sha256-CCgkzUkt9YqTJt9tPBLmYXW6ZuRoMDd7xahYmNXgfM0=";
>    };
>  
> +  patches = [(fetchpatch {
> +    url = "https://patch-diff.githubusercontent.com/raw/SoCo/SoCo/pull/811.patch";
> +    sha256 = "sha256-GBd74c8zc25ROO411SZ9TTa+bi8yXJaaOQqY9FM1qj4=";
> +  })];

```suggestion
  patches = [
    (fetchpatch {
      url = "https://patch-diff.githubusercontent.com/raw/SoCo/SoCo/pull/811.patch";
      sha256 = "sha256-GBd74c8zc25ROO411SZ9TTa+bi8yXJaaOQqY9FM1qj4=";
    })
  ];
```
