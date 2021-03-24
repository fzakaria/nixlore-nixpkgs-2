From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lzwolf: init at 20220104
Date: Wed, 24 Mar 2021 17:24:42 +0000
Message-ID: <117437.rc600703139@nixpkgs.nixlore.dev>
In-Reply-To: <117437.patch.290b04c5a8cf@nixpkgs.nixlore.dev>
References: <117437@nixpkgs.nixlore.dev> <117437.patch.290b04c5a8cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117437#discussion_r600703139
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/lzwolf/default.nix b/pkgs/games/lzwolf/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  ];
> +
> +  cmakeFlags = [
> +    "-DCMAKE_BUILD_TYPE=Release"
> +    "-DGPL=ON"
> +  ];
> +
> +  enableParallelBuilding = true;

```suggestion
```

set by cmake automatically.
