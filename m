From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gpm: fix static build
Date: Thu, 11 Nov 2021 13:31:55 +0000
Message-ID: <144909.rc747501397@nixpkgs.nixlore.dev>
In-Reply-To: <144909.patch.fc3db96f2bc2@nixpkgs.nixlore.dev>
References: <144909@nixpkgs.nixlore.dev> <144909.patch.fc3db96f2bc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144909#discussion_r747501397
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gpm/default.nix b/pkgs/servers/gpm/default.nix
> @@ -1,16 +1,18 @@
> [...]
> -  pname = "gpm";
> -  version = "1.20.7";
> -
> -  src = fetchurl {
> -    url = "https://www.nico.schottelius.org/software/gpm/archives/gpm-${version}.tar.bz2";
> -    sha256 = "13d426a8h403ckpc8zyf7s2p5rql0lqbg2bv0454x0pvgbfbf4gh";
> +  pname = "gpm-unstable";
> +  version = "2020-06-17";

```suggestion
  pname = "gpm";
  version = "unstable-2020-06-17";
```
