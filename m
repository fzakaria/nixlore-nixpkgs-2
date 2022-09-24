From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] check-meta.nix, lib/types.nix: type check changes, more documentation
Date: Sat, 24 Sep 2022 12:25:46 +0000
Message-ID: <191171.rc979236451@nixpkgs.nixlore.dev>
In-Reply-To: <191171.patch.6762de9a28e2@nixpkgs.nixlore.dev>
References: <191171@nixpkgs.nixlore.dev> <191171.patch.6762de9a28e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191171#discussion_r979236451
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -248,6 +244,16 @@ let
>        isEnabled = lib.findFirst (x: x == reason) null showWarnings;
>      in if isEnabled != null then builtins.trace msg true else true;
>  
> +
> +  # Some surface-level type check. We are using NixOS'

```suggestion
  # A shallow type check. We are using NixOS'
```
