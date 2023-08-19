From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qscreenshot: 1.0 -> unstable-2021-10-18
Date: Sat, 19 Aug 2023 21:31:38 +0000
Message-ID: <247997.rc1299270404@nixpkgs.nixlore.dev>
In-Reply-To: <247997.patch.3c6eecb8719e@nixpkgs.nixlore.dev>
References: <247997@nixpkgs.nixlore.dev> <247997.patch.3c6eecb8719e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247997#discussion_r1299270404
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/qscreenshot/default.nix b/pkgs/applications/graphics/qscreenshot/default.nix
> @@ -1,23 +1,34 @@
> [...]
>  
> -  src = fetchurl {
> -    url = "mirror://sourceforge/qscreenshot/qscreenshot-${version}-src.tar.gz";
> -    sha256 = "1spj5fg2l8p5bk81xsv6hqn1kcrdiy54w19jsfb7g5i94vcb1pcx";
> +  src = fetchgit {
> +    url = "https://git.code.sf.net/p/qscreenshot/code";
> +    rev = "e340f06ae2f1a92a353eaa68e103d1c840adc12d";
> +    sha256 = "0mdiwn74vngiyazr3lq72f3jnv5zw8wyd2dw6rik6dbrvfs69jig";

```suggestion
    hash = "sha256-L8pktNt5NTNjNryJ5jniv2wrhxMH05G/8vHZTY7lsVU=";
```
