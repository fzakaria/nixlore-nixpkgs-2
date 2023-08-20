From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-bars: init at 2023-08-08
Date: Sun, 20 Aug 2023 15:47:11 +0000
Message-ID: <247982.rc1299398043@nixpkgs.nixlore.dev>
In-Reply-To: <247982.patch.f4ef1153c6a2@nixpkgs.nixlore.dev>
References: <247982@nixpkgs.nixlore.dev> <247982.patch.f4ef1153c6a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247982#discussion_r1299398043
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-bars/default.nix b/pkgs/applications/version-management/git-bars/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    git
> +    python3Packages.setuptools
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/knadh/git-bars";
> +    description = "A utility for visualising git commit activity as bars on the terminal";
> +    license = licenses.unfree; # no license in repository

```suggestion
    license = licenses.mit;
```

It was updated yesterday. What about update this expression too?
