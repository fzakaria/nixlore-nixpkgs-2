From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rasdaemon: init at 0.6.7.
Date: Tue, 19 Oct 2021 09:26:49 +0000
Message-ID: <142181.rc731669174@nixpkgs.nixlore.dev>
In-Reply-To: <142181.patch.9242e34bd06d@nixpkgs.nixlore.dev>
References: <142181@nixpkgs.nixlore.dev> <142181.patch.9242e34bd06d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142181#discussion_r731669174
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rasdaemon/default.nix b/pkgs/os-specific/linux/rasdaemon/default.nix
> @@ -0,0 +1,34 @@
> +{ lib, fetchgit, stdenv, perl, autoreconfHook, ... }:
> +stdenv.mkDerivation rec {

```suggestion
{ lib, fetchgit, stdenv, perl, autoreconfHook }:

stdenv.mkDerivation rec {
```
