From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtss: init at 0.6.1
Date: Fri, 23 Oct 2020 00:14:09 +0000
Message-ID: <101431.rc510528401@nixpkgs.nixlore.dev>
In-Reply-To: <101431.patch.4004ed98f500@nixpkgs.nixlore.dev>
References: <101431@nixpkgs.nixlore.dev> <101431.patch.4004ed98f500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101431#discussion_r510528401
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/rtss/default.nix b/pkgs/development/tools/misc/rtss/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, fetchFromGitHub, rustPlatform }:

```suggestion
{ lib, fetchFromGitHub, rustPlatform }:
```

stdenv can be replaced with lib.
