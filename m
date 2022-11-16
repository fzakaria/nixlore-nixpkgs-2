From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] debian-devscripts: 2.16.8 -> 2.22.2, fix debchange editor
Date: Wed, 16 Nov 2022 01:44:57 +0000
Message-ID: <198837.rc1023420703@nixpkgs.nixlore.dev>
In-Reply-To: <198837.patch.a95a64b85f64@nixpkgs.nixlore.dev>
References: <198837@nixpkgs.nixlore.dev> <198837.patch.a95a64b85f64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198837#discussion_r1023420703
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/debian-devscripts/default.nix b/pkgs/tools/misc/debian-devscripts/default.nix
> @@ -1,23 +1,32 @@
>  {lib, stdenv, fetchurl, xz, dpkg
> -, libxslt, docbook_xsl, makeWrapper
> +, libxslt, docbook_xsl, makeWrapper, writeScript

```suggestion
, libxslt, docbook_xsl, makeWrapper, writeShellScript
```
