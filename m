From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Shrink the ZFS closure by making mail support optional
Date: Thu, 14 Jan 2021 09:23:17 +0000
Message-ID: <109345.rc557250928@nixpkgs.nixlore.dev>
In-Reply-To: <109345.patch.a206194b4ec0@nixpkgs.nixlore.dev>
References: <109345@nixpkgs.nixlore.dev> <109345.patch.a206194b4ec0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109345#discussion_r557250928
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/smartmontools/default.nix b/pkgs/tools/system/smartmontools/default.nix
> @@ -1,5 +1,6 @@
>  { lib, stdenv, fetchurl, autoreconfHook
> -, mailutils, inetutils
> +, mailutils, enableMail ? true
> +, inetutils
>  , IOKit ? null , ApplicationServices ? null }:

```suggestion
, IOKit, ApplicationServices }:
```
