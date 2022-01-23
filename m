From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Groestlcoin: init at 22.0
Date: Sun, 23 Jan 2022 03:39:05 +0000
Message-ID: <156184.rc790214346@nixpkgs.nixlore.dev>
In-Reply-To: <156184.patch.667ff184351c@nixpkgs.nixlore.dev>
References: <156184@nixpkgs.nixlore.dev> <156184.patch.667ff184351c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156184#discussion_r790214346
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/groestlcoin/default.nix b/pkgs/applications/blockchains/groestlcoin/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +    owner = "Groestlcoin";
> +    repo = "groestlcoin";
> +    rev = "v${version}";
> +    sha256 = "104zzcigpk976iqyinjn6mw3l36zb1if7249iz44ds1zaxv3g1v1";
> +  };
> +
> +  nativeBuildInputs =
> +    [ autoreconfHook pkg-config ]

```suggestion
  nativeBuildInputs = [ autoreconfHook pkg-config ]
```
