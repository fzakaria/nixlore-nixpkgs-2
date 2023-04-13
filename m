From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dtrx: 8.4.0 -> 8.5.0
Date: Thu, 13 Apr 2023 13:33:16 +0000
Message-ID: <225953.rc1165529899@nixpkgs.nixlore.dev>
In-Reply-To: <225953.patch.6c011046e48c@nixpkgs.nixlore.dev>
References: <225953@nixpkgs.nixlore.dev> <225953.patch.6c011046e48c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225953#discussion_r1165529899
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/dtrx/default.nix b/pkgs/tools/compression/dtrx/default.nix
> @@ -21,15 +21,20 @@
> [...]
>      repo = "dtrx";
>      rev = "refs/tags/${version}";
> -    sha256 = "sha256-G+W0qY8s30cYSmOEy9Kkx+Wr48n7+6FuzL34GvwdKtg=";
> +    sha256 = "sha256-jx2IHa7Ztg8Dbwgm8mSJQKtNpg0sg5axGssBMTAMDI0=";
>    };
>  
> +  # https://github.com/dtrx-py/dtrx/issues/45
> +  patchPhase = ''

```suggestion
  postPatch = ''
```
