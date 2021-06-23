From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ipfs:_0.8.0_=E2=86=92_0.9.0?=
Date: Wed, 23 Jun 2021 10:56:06 +0000
Message-ID: <127871.rc656983438@nixpkgs.nixlore.dev>
In-Reply-To: <127871.patch.d96ccfaf16c5@nixpkgs.nixlore.dev>
References: <127871@nixpkgs.nixlore.dev> <127871.patch.d96ccfaf16c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127871#discussion_r656983438
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ipfs/default.nix b/pkgs/applications/networking/ipfs/default.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "0.9.0";
>    rev = "v${version}";
>  
>    # go-ipfs makes changes to it's source tarball that don't match the git source.
>    src = fetchurl {
>      url = "https://github.com/ipfs/go-ipfs/releases/download/${rev}/go-ipfs-source.tar.gz";
> -    sha256 = "sha256-uK3+Ekr5AM6mmGmjFSj1Rotm5pbH657BYUlP9B39WEw=";
> +    sha256 = "sha256:1fyffnw1d860w7gwm6ijbgrh68297z5bmvww8yqfshm3xgvcs6bf";

```suggestion
    sha256 = "1fyffnw1d860w7gwm6ijbgrh68297z5bmvww8yqfshm3xgvcs6bf";
```
