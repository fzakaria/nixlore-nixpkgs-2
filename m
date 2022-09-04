From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepmenu: init at 1.2.2
Date: Sun, 04 Sep 2022 11:25:25 +0000
Message-ID: <163667.rc962296848@nixpkgs.nixlore.dev>
In-Reply-To: <163667.patch.0c5624ceb1f3@nixpkgs.nixlore.dev>
References: <163667@nixpkgs.nixlore.dev> <163667.patch.0c5624ceb1f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163667#discussion_r962296848
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/keepmenu/default.nix b/pkgs/applications/misc/keepmenu/default.nix
> @@ -0,0 +1,33 @@
> +{ lib, python3Packages, python3 }:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "keepmenu";
> +  version = "1.2.2";
> +  disabled = python3Packages.pythonOlder "3.7";

```suggestion
```
We don't need this because python3 is 3.10 right now and won't be downgraded.
