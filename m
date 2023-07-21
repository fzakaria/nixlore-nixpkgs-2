From: "GiggleSquid" <GiggleSquid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ccemux: 1.1.1 -> unstable-2023-07-08
Date: Fri, 21 Jul 2023 05:55:47 +0000
Message-ID: <243451.rc1270253199@nixpkgs.nixlore.dev>
In-Reply-To: <243451.patch.8217e2362e0d@nixpkgs.nixlore.dev>
References: <243451@nixpkgs.nixlore.dev> <243451.patch.8217e2362e0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243451#discussion_r1270253199
X-GitHub-Login: GiggleSquid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/ccemux/default.nix b/pkgs/applications/emulators/ccemux/default.nix
> @@ -3,19 +3,19 @@
> [...]
>  
>    baseUrl = "https://emux.cc/versions/${lib.substring 0 8 rev}/CCEmuX";
>    jar =
>      if useCCTweaked
>      then fetchurl {
>        url = "${baseUrl}-cct.jar";
> -      sha256 = "0d9gzi1h5vz32fp4lfn7dam189jcm7bwbqwmlpj0c47p8l0d4lsv";
> +      sha256 = "B9Zan6wpYnUtaNbUIrXvkchPiEquMs9R2Kiqg85/VdY=";

[fetchurl hash](https://nixos.org/manual/nixpkgs/stable/#fetchurl)
>The hash is typically hash, although many more hash algorithms are supported. Nixpkgs contributors are currently recommended to use hash.

```suggestion
      hash = "sha256-B9Zan6wpYnUtaNbUIrXvkchPiEquMs9R2Kiqg85/VdY=";
```
