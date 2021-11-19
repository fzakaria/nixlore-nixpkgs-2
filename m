From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] losslessaudiochecker: init at 2.0.5
Date: Fri, 19 Nov 2021 12:26:41 +0000
Message-ID: <143227.rc753150249@nixpkgs.nixlore.dev>
In-Reply-To: <143227.patch.de31473c422e@nixpkgs.nixlore.dev>
References: <143227@nixpkgs.nixlore.dev> <143227.patch.de31473c422e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143227#discussion_r753150249
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/losslessaudiochecker/default.nix b/pkgs/applications/audio/losslessaudiochecker/default.nix
> @@ -0,0 +1,29 @@
> +{ lib, stdenv, fetchurl, autoPatchelfHook }:
> +
> +stdenv.mkDerivation {
> +  pname = "losslessaudiochecker";
> +  version = "2.0.5";
> +
> +  src = fetchurl {
> +    url = "https://losslessaudiochecker.com/dl/LAC-Linux-64bit.tar.gz";

```suggestion
    url = "https://web.archive.org/web/20211119122205/https://losslessaudiochecker.com/dl/LAC-Linux-64bit.tar.gz";
```
We want to use versioned download links.
