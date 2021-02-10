From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] e2tools: 0.0.16 -> 0.1.0
Date: Wed, 10 Feb 2021 16:52:45 +0000
Message-ID: <111955.rc573900347@nixpkgs.nixlore.dev>
In-Reply-To: <111955.patch.eaa3ead56b38@nixpkgs.nixlore.dev>
References: <111955@nixpkgs.nixlore.dev> <111955.patch.eaa3ead56b38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111955#discussion_r573900347
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/e2tools/default.nix b/pkgs/tools/filesystems/e2tools/default.nix
> @@ -1,21 +1,23 @@
> [...]
>    pname = "e2tools";
> -  version = "0.0.16";
> +  version = "0.1.0";
>  
> -  src = fetchurl {
> -    url = "http://home.earthlink.net/~k_sheff/sw/${pname}/${pname}-${version}.tar.gz";
> -    sha256 = "16wlc54abqz06dpipjdkw58bncpkxlj5f55lkzy07k3cg0bqwg2f";
> +src = fetchFromGitHub {

```suggestion
  src = fetchFromGitHub {
```
