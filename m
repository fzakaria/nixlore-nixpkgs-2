From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jbang: init at 0.58.0
Date: Sun, 10 Jan 2021 06:51:14 +0000
Message-ID: <108908.rc554521345@nixpkgs.nixlore.dev>
In-Reply-To: <108908.patch.1288812ae0fd@nixpkgs.nixlore.dev>
References: <108908@nixpkgs.nixlore.dev> <108908.patch.1288812ae0fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108908#discussion_r554521345
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jbang/default.nix b/pkgs/development/tools/jbang/default.nix
> @@ -0,0 +1,40 @@
> +{ stdenv, lib, fetchzip, jdk, makeWrapper, coreutils, curl }:
> +stdenv.mkDerivation rec {

```suggestion
{ stdenv, lib, fetchzip, jdk, makeWrapper, coreutils, curl }:

stdenv.mkDerivation rec {
```
