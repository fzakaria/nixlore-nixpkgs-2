From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.rtlcss: use buildNpmPackage
Date: Thu, 31 Aug 2023 15:28:00 +0000
Message-ID: <252265.rc1311815631@nixpkgs.nixlore.dev>
In-Reply-To: <252265.patch.4bd46be9f52c@nixpkgs.nixlore.dev>
References: <252265@nixpkgs.nixlore.dev> <252265.patch.4bd46be9f52c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252265#discussion_r1311815631
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rtlcss/default.nix b/pkgs/development/libraries/rtlcss/default.nix
> @@ -0,0 +1,24 @@
> +{ buildNpmPackage, fetchFromGitHub, lib, ... }:

```suggestion
{ buildNpmPackage, fetchFromGitHub, lib }:
```
