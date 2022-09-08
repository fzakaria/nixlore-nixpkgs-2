From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] l3afpad: init at unstable-2022-02-14
Date: Thu, 08 Sep 2022 20:26:28 +0000
Message-ID: <182332.rc966389939@nixpkgs.nixlore.dev>
In-Reply-To: <182332.patch.2ddb29e48ea4@nixpkgs.nixlore.dev>
References: <182332@nixpkgs.nixlore.dev> <182332.patch.2ddb29e48ea4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182332#discussion_r966389939
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/l3afpad/default.nix b/pkgs/applications/editors/l3afpad/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, stdenv, fetchurl, intltool, pkg-config, gtk3, fetchFromGitHub
> +, autoreconfHook, wrapGAppsHook }:
> +
> +stdenv.mkDerivation rec {
> +  version = "unstable-2022-02-17";

From what I am seeing here: https://github.com/stevenhoneyman/l3afpad/commit/16f22222116b78b7f6a6fd83289937cdaabed624

```suggestion
  version = "unstable-2022-02-14";
```
