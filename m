From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tools/misc: replace name with pname&version
Date: Tue, 03 Aug 2021 11:32:25 +0000
Message-ID: <132359.rc681673932@nixpkgs.nixlore.dev>
In-Reply-To: <132359.patch.1450bc80fbd2@nixpkgs.nixlore.dev>
References: <132359@nixpkgs.nixlore.dev> <132359.patch.1450bc80fbd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132359#discussion_r681673932
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/sixpair/default.nix b/pkgs/tools/misc/sixpair/default.nix
> @@ -1,6 +1,7 @@
>  { lib, stdenv, fetchurl, libusb-compat-0_1 }:
>  stdenv.mkDerivation {
> -  name = "sixpair-2007-04-18";
> +  pname = "sixpair";
> +  version = "2007-04-18";

```suggestion
  version = "unstable-2007-04-18";
```
