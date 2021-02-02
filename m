From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rt{audio,midi}: refactor
Date: Tue, 02 Feb 2021 09:06:11 +0000
Message-ID: <111621.rc568432648@nixpkgs.nixlore.dev>
In-Reply-To: <111621.patch.d8262fc7fb3f@nixpkgs.nixlore.dev>
References: <111621@nixpkgs.nixlore.dev> <111621.patch.d8262fc7fb3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111621#discussion_r568432648
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/audio/rtmidi/default.nix b/pkgs/development/libraries/audio/rtmidi/default.nix
> @@ -1,5 +1,20 @@
> [...]
> +, jack
> +, coremidiSupport ? stdenv.hostPlatform.isDarwin
> +, CoreMIDI
> +}:
>  
> +let
> +  inherit (lib) optional;
> +in

```suggestion
```
