From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OVMF: add support for http boot
Date: Tue, 16 Feb 2021 00:44:04 +0000
Message-ID: <113243.rc576485785@nixpkgs.nixlore.dev>
In-Reply-To: <113243.patch.a964b3cb6f13@nixpkgs.nixlore.dev>
References: <113243@nixpkgs.nixlore.dev> <113243.patch.a964b3cb6f13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113243#discussion_r576485785
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/OVMF/default.nix b/pkgs/applications/virtualization/OVMF/default.nix
> @@ -1,6 +1,7 @@
>  { stdenv, lib, edk2, util-linux, nasm, iasl
>  , csmSupport ? false, seabios ? null
> -, secureBoot ? false
> +, secureBoot ? false,

```suggestion
, secureBoot ? false
```
