From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notesnook: init at 2.5.7
Date: Tue, 25 Apr 2023 11:14:22 +0000
Message-ID: <209203.rc1176365439@nixpkgs.nixlore.dev>
In-Reply-To: <209203.patch.c19472b46e83@nixpkgs.nixlore.dev>
References: <209203@nixpkgs.nixlore.dev> <209203.patch.c19472b46e83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209203#discussion_r1176365439
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/notesnook/default.nix b/pkgs/applications/misc/notesnook/default.nix
> @@ -0,0 +1,77 @@
> +{ lib, stdenv, appimageTools, fetchurl, undmg }:
> +
> +let
> +  pname = "notesnook";
> +  version = "2.3.0";
> +  name = "${pname}-${version}";

```suggestion
```
