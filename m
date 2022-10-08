From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] p4: 2021.2.2201121 -> 2022.1.2305383, build from source and remove unfree binaries
Date: Sat, 08 Oct 2022 00:20:42 +0000
Message-ID: <190105.rc990560069@nixpkgs.nixlore.dev>
In-Reply-To: <190105.patch.2576bb2c1831@nixpkgs.nixlore.dev>
References: <190105@nixpkgs.nixlore.dev> <190105.patch.2576bb2c1831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190105#discussion_r990560069
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/p4/default.nix b/pkgs/applications/version-management/p4/default.nix
> @@ -1,31 +1,108 @@
> [...]
> -  version = "2021.2.2201121";
> +  inherit version;
>  
>    src = fetchurl {
> -    # actually  https://cdist2.perforce.com/perforce/r21.2/bin.linux26x86_64/helix-core-server.tgz but upstream deletes releases
> -    url = "https://web.archive.org/web/20211118024943/https://cdist2.perforce.com/perforce/r21.2/bin.linux26x86_64/helix-core-server.tgz";
> -    sha256 = "sha256-SrfI2ZD7KDyttCd8+fo8g4UZKljYYO/SbzqrS9tAcC8=";
> +    # Upstream replaces minor versions, so use cached URL.

```suggestion
    # Upstream replaces minor versions, so use cached URL.
```
```suggestion
    # Upstream replaces minor versions, so use archived URL.
```
