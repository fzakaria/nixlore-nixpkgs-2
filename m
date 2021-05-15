From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archivebox: init at 0.6.2
Date: Sat, 15 May 2021 10:29:55 +0000
Message-ID: <122841.rc632928009@nixpkgs.nixlore.dev>
In-Reply-To: <122841.patch.1f0748370f4e@nixpkgs.nixlore.dev>
References: <122841@nixpkgs.nixlore.dev> <122841.patch.1f0748370f4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122841#discussion_r632928009
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/backup/archivebox/default.nix b/pkgs/applications/backup/archivebox/default.nix
> @@ -0,0 +1,38 @@
> +{ lib, stdenv, fetchFromGitHub, python3Packages, }:
> +
> +python3Packages.buildPythonApplication rec {

```suggestion
python3.pkgs.buildPythonApplication rec {
```
