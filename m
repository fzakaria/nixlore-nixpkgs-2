From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ioquake3: 2019-05-29 -> 2020-08-29
Date: Tue, 29 Dec 2020 17:16:52 +0000
Message-ID: <96935.rc549783424@nixpkgs.nixlore.dev>
In-Reply-To: <96935.patch.d6d9eb5593f4@nixpkgs.nixlore.dev>
References: <96935@nixpkgs.nixlore.dev> <96935.patch.d6d9eb5593f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96935#discussion_r549783424
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/quake3/ioquake/default.nix b/pkgs/games/quake3/ioquake/default.nix
> @@ -4,13 +4,13 @@
> [...]
>      repo = "ioq3";
> -    rev = "350b8f9c7c88c002dccea4f0350f1919b86d3b4e";
> -    sha256 = "17qkqi22f2fyh6bnfcf1zz2lycgv08d6aw52sf0hqw7r3qq86d08";
> +    rev = "c0b15329e304013ac222a4cbba2458c407525553";
> +    sha256 = "03s7icflms2hv41m0qgwk2rc8h8mhxhyy4xw3g398jlrl2pqd3mx";
>    };
>  
>    nativeBuildInputs = [ which pkgconfig ];

```suggestion
  nativeBuildInputs = [ which pkg-config ];
```
