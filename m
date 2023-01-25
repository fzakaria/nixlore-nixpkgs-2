From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libarchive: backport fix for static linking
Date: Wed, 25 Jan 2023 10:25:14 +0000
Message-ID: <212540.rc1086456797@nixpkgs.nixlore.dev>
In-Reply-To: <212540.patch.201148d02bd1@nixpkgs.nixlore.dev>
References: <212540@nixpkgs.nixlore.dev> <212540.patch.201148d02bd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212540#discussion_r1086456797
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libarchive/default.nix b/pkgs/development/libraries/libarchive/default.nix
> @@ -31,7 +32,7 @@ in
>  assert xarSupport -> libxml2 != null;
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "libarchive";
> -  version = "3.6.2";
> +  version = "3.6.2";   # please drop the patch at the bottom of the file when bumping

```suggestion
```

Redundant.
