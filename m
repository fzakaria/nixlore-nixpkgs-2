From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rofi-rbw : init at 0.5.0
Date: Sat, 07 May 2022 05:36:07 +0000
Message-ID: <171160.rc867307212@nixpkgs.nixlore.dev>
In-Reply-To: <171160.patch.a51d7fe682d5@nixpkgs.nixlore.dev>
References: <171160@nixpkgs.nixlore.dev> <171160.patch.a51d7fe682d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171160#discussion_r867307212
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rofi-rbw/default.nix b/pkgs/applications/misc/rofi-rbw/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, buildPythonApplication, fetchFromGitHub, configargparse, pytestCheckHook

```suggestion
{ lib, buildPythonApplication, fetchFromGitHub, configargparse
```
