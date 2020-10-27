From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tilp2: init at 1.18
Date: Tue, 27 Oct 2020 01:01:24 +0000
Message-ID: <101796.rc512355219@nixpkgs.nixlore.dev>
In-Reply-To: <101796.patch.99d0610e03f0@nixpkgs.nixlore.dev>
References: <101796@nixpkgs.nixlore.dev> <101796.patch.99d0610e03f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101796#discussion_r512355219
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/gfm/default.nix b/pkgs/applications/science/math/gfm/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    libticonv
> +  ];
> +
> +  NIX_CFLAGS_COMPILE = "-I${libticables2}/include/tilp2";
> +
> +  meta = with stdenv.lib; {
> +    changelog = "http://lpg.ticalc.org/prj_tilp/news.html";
> +    description = "The GFM is an application allowing to manipulate single/group/tigroup files";

Suggest change to
```nix
description = "Group File Manager (GFM) allows manipulation of single/group/tigroup files";
```
