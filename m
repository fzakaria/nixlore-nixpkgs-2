From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rofi-rbw : init at 0.5.0
Date: Fri, 06 May 2022 08:57:12 +0000
Message-ID: <171160.rc866627408@nixpkgs.nixlore.dev>
In-Reply-To: <171160.patch.a51d7fe682d5@nixpkgs.nixlore.dev>
References: <171160@nixpkgs.nixlore.dev> <171160.patch.a51d7fe682d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171160#discussion_r866627408
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rofi-rbw/default.nix b/pkgs/applications/misc/rofi-rbw/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, python3Packages, fetchFromGitHub, }:
> +
> +python3Packages.buildPythonApplication rec {

```suggestion
buildPythonApplication rec {
```
