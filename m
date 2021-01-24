From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koreader 2020.12 -> 2021.01
Date: Sun, 24 Jan 2021 01:51:22 +0000
Message-ID: <110648.rc563223812@nixpkgs.nixlore.dev>
In-Reply-To: <110648.patch.26994cd38489@nixpkgs.nixlore.dev>
References: <110648@nixpkgs.nixlore.dev> <110648.patch.26994cd38489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110648#discussion_r563223812
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/koreader/default.nix b/pkgs/applications/misc/koreader/default.nix
> @@ -11,12 +11,12 @@
> [...]
>  in stdenv.mkDerivation rec {
>    pname = "koreader";
> -  version = "2020.12";
> +  version = "2021.01";
>  
>    src = fetchurl {
>      url =
>        "https://github.com/koreader/koreader/releases/download/v${version}/koreader-${version}-amd64.deb";

```suggestion
    url = "https://github.com/koreader/koreader/releases/download/v${version}/koreader-${version}-amd64.deb";
```
