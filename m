From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zasm: 4.2.6 -> 4.4.7, fix darwin build and cross-compilation
Date: Wed, 17 Feb 2021 15:36:49 +0000
Message-ID: <113402.rc577713475@nixpkgs.nixlore.dev>
In-Reply-To: <113402.patch.05ce344fe1e6@nixpkgs.nixlore.dev>
References: <113402@nixpkgs.nixlore.dev> <113402.patch.05ce344fe1e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113402#discussion_r577713475
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zasm/default.nix b/pkgs/development/compilers/zasm/default.nix
> @@ -1,20 +1,22 @@
> [...]
> +
>    src = fetchFromGitHub {
>      owner = "megatokio";
>      repo = "zasm";
> -    rev = "f1424add17a5514895a598d6b5e3982579961519";
> -    sha256 = "1kqnqdqp2bfsazs6vfx2aiqanxxagn8plx8g6rc11vmr8yqnnpks";
> +    rev = version;
> +    sha256 = "sha256-XBf852JYplyw3QDyPKTFw+THaL8c7Cm5pFhTVbeh2FE=";

```suggestion
    sha256 = "0rpz9x62njvm7fr4x2qc6w9didb5glx5f3amnb3bwjrjj23dxxir";
```
