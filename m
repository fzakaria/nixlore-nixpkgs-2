From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stenc: 1.0.7 -> 1.0.8
Date: Thu, 21 Jan 2021 16:30:59 +0000
Message-ID: <99418.rc562021470@nixpkgs.nixlore.dev>
In-Reply-To: <99418.patch.5dd1286cfa7e@nixpkgs.nixlore.dev>
References: <99418@nixpkgs.nixlore.dev> <99418.patch.5dd1286cfa7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99418#discussion_r562021470
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/stenc/default.nix b/pkgs/tools/backup/stenc/default.nix
> @@ -1,14 +1,29 @@
> [...]
>      owner = "scsitape";
>      repo = "stenc";
>      rev = version;
> -    sha256 = "1778m1zcyzyf42k5m496yqh0gv6kqhb0sq5983dhky1fccjl905k";
> +    sha256 = "0dsmvr1xpwkcd9yawv4c4vna67yag7jb8jcgn2amywz7nkpzmyxd";
> +  };
> +
> +  nativeBuildInputs = [ autoconf automake autoreconfHook ];

```suggestion
  nativeBuildInputs = [ autoreconfHook ];
```

autoreconfHook should include those.
