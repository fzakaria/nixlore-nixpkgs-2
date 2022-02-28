From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update mongodb to 4.4/5.0
Date: Mon, 28 Feb 2022 10:11:44 +0000
Message-ID: <137939.rc815746207@nixpkgs.nixlore.dev>
In-Reply-To: <137939.patch.462b1e4473d3@nixpkgs.nixlore.dev>
References: <137939@nixpkgs.nixlore.dev> <137939.patch.462b1e4473d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137939#discussion_r815746207
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/mongodb/mongodb.nix b/pkgs/servers/nosql/mongodb/mongodb.nix
> @@ -1,5 +1,5 @@
>  { lib, stdenv, fetchurl, sconsPackages, boost, gperftools, pcre-cpp, snappy, zlib, libyamlcpp
> -, sasl, openssl, libpcap, curl, Security, CoreFoundation, cctools }:
> +, sasl, openssl, libpcap, python3, curl, Security, CoreFoundation, cctools, lzma ? null }:

```suggestion
, sasl, openssl, libpcap, python3, curl, Security, CoreFoundation, cctools, xz }:
```
