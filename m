From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libaal: 1.0.6 -> 1.0.7
Date: Sat, 13 Jan 2024 22:34:49 +0000
Message-ID: <223578.rc1451615766@nixpkgs.nixlore.dev>
In-Reply-To: <223578.patch.35ee9a5b5beb@nixpkgs.nixlore.dev>
References: <223578@nixpkgs.nixlore.dev> <223578.patch.35ee9a5b5beb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223578#discussion_r1451615766
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libaal/default.nix b/pkgs/development/libraries/libaal/default.nix
> @@ -1,16 +1,14 @@
> [...]
> -  version = "1.0.6";
> +  version = "1.0.7";
>    pname = "libaal";
>  
>    src = fetchurl {
>      url = "mirror://sourceforge/reiser4/${pname}-${version}.tar.gz";
> -    sha256 = "176f2sns6iyxv3h9zyirdinjwi05gdak48zqarhib2s38rvm98di";
> +    sha256 = "sha256-fIVohp2PVCaNaQRVJ4zfW8mukiiqM3BgF8Vwu9qrmJE=";

```suggestion
    hash = "sha256-fIVohp2PVCaNaQRVJ4zfW8mukiiqM3BgF8Vwu9qrmJE=";
```
