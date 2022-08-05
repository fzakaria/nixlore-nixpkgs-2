From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-llvm-cov: init at 0.4.13
Date: Fri, 05 Aug 2022 18:08:26 +0000
Message-ID: <185183.rc939053948@nixpkgs.nixlore.dev>
In-Reply-To: <185183.patch.9caa413254bc@nixpkgs.nixlore.dev>
References: <185183@nixpkgs.nixlore.dev> <185183.patch.9caa413254bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185183#discussion_r939053948
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-llvm-cov/default.nix b/pkgs/development/tools/rust/cargo-llvm-cov/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-DfkBBPlJhxKeH6LZPAm3AQfqwNWTTSlxANUxMTGha28=";
> +  };
> +  srcCrate = fetchCrate {
> +    inherit pname version;
> +    sha256 = "sha256-x1M1rvQXiNX1HUgBtCLJy2Pdkes8I0ucGpNSweT5Tfs=";
> +  };
> +  prePatch = ''

```suggestion

  postPatch = ''
```
