From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] anbox: fixes and upgrades
Date: Sun, 08 Aug 2021 04:36:51 +0000
Message-ID: <125600.rc684713468@nixpkgs.nixlore.dev>
In-Reply-To: <125600.patch.099461162342@nixpkgs.nixlore.dev>
References: <125600@nixpkgs.nixlore.dev> <125600.patch.099461162342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125600#discussion_r684713468
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/anbox/default.nix b/pkgs/os-specific/linux/anbox/default.nix
> @@ -85,7 +79,7 @@ stdenv.mkDerivation rec {
>      systemd
>    ];
>  
> -  patchPhase = ''
> +  prePatch = ''

```suggestion
  postPatch = ''
```

otherwise patches no longer rapply.
