From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bbswitch: unbreak on 5.18
Date: Mon, 30 May 2022 14:38:28 +0000
Message-ID: <175162.rc884896165@nixpkgs.nixlore.dev>
In-Reply-To: <175162.patch.c95fff781f8c@nixpkgs.nixlore.dev>
References: <175162@nixpkgs.nixlore.dev> <175162.patch.c95fff781f8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175162#discussion_r884896165
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bbswitch/default.nix b/pkgs/os-specific/linux/bbswitch/default.nix
> @@ -1,8 +1,9 @@
> +
>  { lib, stdenv, fetchFromGitHub, fetchpatch, kernel, runtimeShell }:
>  
>  let
>    baseName = "bbswitch";
> -  version = "0.8";
> +  version = "2021-11-29";

[Per the manual](https://nixos.org/manual/nixpkgs/unstable/#sec-package-naming),

```suggestion
  version = "unstable-2021-11-29";
```
