From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openseachest: init at 21.06.21
Date: Tue, 19 Oct 2021 12:31:05 +0000
Message-ID: <142151.rc731813781@nixpkgs.nixlore.dev>
In-Reply-To: <142151.patch.83fa3d7c121a@nixpkgs.nixlore.dev>
References: <142151@nixpkgs.nixlore.dev> <142151.patch.83fa3d7c121a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142151#discussion_r731813781
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/openseachest/default.nix b/pkgs/tools/system/openseachest/default.nix
> @@ -0,0 +1,38 @@
> +{ lib
> +, pkgs
> +, fetchFromGitHub
> +, stdenv
> +}:
> +stdenv.mkDerivation rec {

```suggestion
}:

stdenv.mkDerivation rec {
```
