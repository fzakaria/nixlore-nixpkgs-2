From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.desktop-notifier: 3.3.2 -> 3.3.5
Date: Sun, 27 Mar 2022 10:27:56 +0000
Message-ID: <162762.rc835885416@nixpkgs.nixlore.dev>
In-Reply-To: <162762.patch.14ef3003e3d0@nixpkgs.nixlore.dev>
References: <162762@nixpkgs.nixlore.dev> <162762.patch.14ef3003e3d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162762#discussion_r835885416
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/desktop-notifier/default.nix b/pkgs/development/python-modules/desktop-notifier/default.nix
> @@ -10,14 +10,14 @@
>  
>  buildPythonPackage rec {
>    pname = "desktop-notifier";
> -  version = "3.3.2";
> +  version = "3.3.5";

```suggestion
  version = "3.3.5";
  format = "pyproject";
```
