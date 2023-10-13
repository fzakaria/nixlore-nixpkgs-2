From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnucash: build and include documentation
Date: Fri, 13 Oct 2023 15:31:45 +0000
Message-ID: <260887.rc1358419092@nixpkgs.nixlore.dev>
In-Reply-To: <260887.patch.febe2cc288fc@nixpkgs.nixlore.dev>
References: <260887@nixpkgs.nixlore.dev> <260887.patch.febe2cc288fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260887#discussion_r1358419092
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/gnucash/default.nix b/pkgs/applications/office/gnucash/default.nix
> @@ -25,14 +26,14 @@
>  , wrapGAppsHook
>  }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (oldAttrs: {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
