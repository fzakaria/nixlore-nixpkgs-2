From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] keyd: init at 2.2.5-beta and Keyd module
Date: Wed, 22 Jun 2022 12:43:08 +0000
Message-ID: <158793.rc903694447@nixpkgs.nixlore.dev>
In-Reply-To: <158793@nixpkgs.nixlore.dev>
References: <158793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158793#discussion_r903694447
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/keyd/default.nix b/pkgs/tools/inputmethods/keyd/default.nix
> @@ -0,0 +1,32 @@
> +{ lib, stdenv, python3Packages, python3, fetchFromGitHub }:

```suggestion
{ lib, stdenv, python3, fetchFromGitHub }:
```
