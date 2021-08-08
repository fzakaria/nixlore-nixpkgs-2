From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chataigne: init at 1.8.0
Date: Sun, 08 Aug 2021 17:18:29 +0000
Message-ID: <131872.rc684804433@nixpkgs.nixlore.dev>
In-Reply-To: <131872.patch.7769d6e517b1@nixpkgs.nixlore.dev>
References: <131872@nixpkgs.nixlore.dev> <131872.patch.7769d6e517b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131872#discussion_r684804433
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/chataigne/default.nix b/pkgs/applications/misc/chataigne/default.nix
> @@ -0,0 +1,34 @@
> +{ lib, fetchurl, appimageTools, pkgs }:

```suggestion
{ lib, fetchurl, appimageTools, }:
```
please list the packages you use individually.
