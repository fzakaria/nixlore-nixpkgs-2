From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onnxruntime: 1.13.1 -> 1.15.1 and build on Darwin
Date: Thu, 13 Jul 2023 19:52:38 +0000
Message-ID: <226734.rc1262995035@nixpkgs.nixlore.dev>
In-Reply-To: <226734.patch.6ae62cd2c872@nixpkgs.nixlore.dev>
References: <226734@nixpkgs.nixlore.dev> <226734.patch.6ae62cd2c872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226734#discussion_r1262995035
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/piper/default.nix b/pkgs/tools/audio/piper/default.nix
> @@ -25,6 +25,10 @@ stdenv.mkDerivation {
>  
>    sourceRoot = "source/src/cpp";
>  
> +  patches = [
> +    ./breaking-change-onnxruntime.patch

```suggestion
    ./fix-compilation-with-newer-onnxruntime.patch
```
or something similar
