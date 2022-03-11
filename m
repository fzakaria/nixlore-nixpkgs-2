From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irpf: init at 2022-1.0
Date: Fri, 11 Mar 2022 01:43:15 +0000
Message-ID: <163352.rc824320370@nixpkgs.nixlore.dev>
In-Reply-To: <163352.patch.899f1131d406@nixpkgs.nixlore.dev>
References: <163352@nixpkgs.nixlore.dev> <163352.patch.899f1131d406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163352#discussion_r824320370
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/finance/irpf/default.nix b/pkgs/applications/finance/irpf/default.nix
> @@ -0,0 +1,59 @@
> +{ lib, stdenvNoCC, jdk11, makeWrapper, makeDesktopItem, fetchzip, fetchgit, unzip, copyDesktopItems }:

Remove unused arguments and format.

```suggestion
{ lib
, stdenvNoCC
, fetchzip
, copyDesktopItems 
, jdk11
, makeDesktopItem,
, makeWrapper
, unzip
}:
```
