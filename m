From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openconnect-sso: Init at 4430cb09ae
Date: Sun, 05 Nov 2023 16:33:24 +0000
Message-ID: <166831.rc1382606378@nixpkgs.nixlore.dev>
In-Reply-To: <166831.patch.e63c85e69f90@nixpkgs.nixlore.dev>
References: <166831@nixpkgs.nixlore.dev> <166831.patch.e63c85e69f90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166831#discussion_r1382606378
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openconnect-sso/default.nix b/pkgs/tools/networking/openconnect-sso/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +, python3Packages
> +, poetry2nix
> +, substituteAll
> +, qt5
> +}@attrs:
> +
> +let
> +  src = builtins.fetchGit {

```suggestion
  src = fetchgit {
```
This is the reason for the ofborg failure.
