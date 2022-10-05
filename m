From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libajantv2: init at 16.2-bugfix5
Date: Wed, 05 Oct 2022 21:56:32 +0000
Message-ID: <194572.rc988386961@nixpkgs.nixlore.dev>
In-Reply-To: <194572.rc988372228@nixpkgs.nixlore.dev>
References: <194572@nixpkgs.nixlore.dev> <194572.rc988372228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194572#discussion_r988386961
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libajantv2/default.nix b/pkgs/development/libraries/libajantv2/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "aja-video";
> +    repo = "ntv2";
> +    rev = "v${version}";
> +    sha256 = "sha256-h5PKWMwqTeI5/EaTWkjYojuvDU0FyMpzIjWB98UOJwc=";
> +  };
> +

Thanks for the suggestion. I've added it to the derivation, but right know I don't really understand it as it seems to still pack everthing (bin + lib) in one output?

```
> ls -al /nix/store/gr95i264ij66l1hh1cqzq483agsdm2yn-librist-0.2.6/
total 11146
dr-xr-xr-x    4 root root       4 Jan  1  1970 .
drwxrwxr-t 2097 root nixbld 10712 Oct  5 23:54 ..
dr-xr-xr-x    2 root root       6 Jan  1  1970 bin
dr-xr-xr-x    2 root root       5 Jan  1  1970 lib
```

Is there also more you can recommend me about this separation/using it I can read/look through as example?
