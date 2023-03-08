From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: 16.2.10 -> 17.2.5
Date: Wed, 08 Mar 2023 03:45:19 +0000
Message-ID: <219493.rc1128944759@nixpkgs.nixlore.dev>
In-Reply-To: <219493.patch.deb1d7ac1ed8@nixpkgs.nixlore.dev>
References: <219493@nixpkgs.nixlore.dev> <219493.patch.deb1d7ac1ed8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219493#discussion_r1128944759
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
> @@ -140,18 +142,21 @@ let
> [...]
>    sitePackages = ceph-python-env.python.sitePackages;
>  
> -  version = "16.2.10";
> +  version = "17.2.5";
>    src = fetchurl {
>      url = "http://download.ceph.com/tarballs/ceph-${version}.tar.gz";
> -    sha256 = "sha256-342+nUV3mCX7QJfZSnKEfnQFCJwJmVQeYnefJwW/AtU=";
> +    sha256 = "sha256-NiJpwUeROvh0siSaRoRrDm+C0s61CvRiIrbd7JmRspo=";

```suggestion
    hash = "sha256-NiJpwUeROvh0siSaRoRrDm+C0s61CvRiIrbd7JmRspo=";
```

Hash is preferred, as the algorithm is already encoded in the SRI hash.
