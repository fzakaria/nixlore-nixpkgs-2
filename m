From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: patch runtime dlopen calls
Date: Sat, 02 Jan 2021 23:53:43 +0000
Message-ID: <108032.rc550934464@nixpkgs.nixlore.dev>
In-Reply-To: <108032.patch.494ed4d6ee6f@nixpkgs.nixlore.dev>
References: <108032@nixpkgs.nixlore.dev> <108032.patch.494ed4d6ee6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108032#discussion_r550934464
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -160,6 +160,88 @@ stdenv.mkDerivation {
>        --replace \
>        "find_program('objcopy'" \
>        "find_program('${stdenv.cc.bintools.targetPrefix}objcopy'"
> +  '' + (let
> +
> +    # The folllowing dlopen patches ensures that all the features that are

```suggestion
    # The folllowing dlopen patches ensure that all the features that are
```
