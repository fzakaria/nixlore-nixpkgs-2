From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph-csi: init at 3.3.1
Date: Sat, 26 Jun 2021 19:59:56 +0000
Message-ID: <123472.rc659217754@nixpkgs.nixlore.dev>
In-Reply-To: <123472.rc648264617@nixpkgs.nixlore.dev>
References: <123472@nixpkgs.nixlore.dev> <123472.rc648264617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123472#discussion_r659217754
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ceph-csi/default.nix b/pkgs/tools/filesystems/ceph-csi/default.nix
> @@ -0,0 +1,34 @@
> +{ stdenv, lib, go, ceph, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec{

```suggestion
stdenv.mkDerivation rec {
```
