From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c-ares: don't inherit buildPackages from top-level
Date: Fri, 14 Oct 2022 19:11:16 +0000
Message-ID: <196038.rc996060614@nixpkgs.nixlore.dev>
In-Reply-To: <196038@nixpkgs.nixlore.dev>
References: <196038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196038#discussion_r996060614
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/c-ares/default.nix b/pkgs/development/libraries/c-ares/default.nix
> @@ -1,6 +1,6 @@
>  { lib, stdenv, fetchurl, writeTextDir
>  , fetchpatch
> -, withCMake ? true, cmake
> +, withCMake ? true, buildPackages

```suggestion
, withCMake ? true, cmake
```
