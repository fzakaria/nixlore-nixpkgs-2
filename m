From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] synology-drive: init at 3.0.1-12674
Date: Tue, 16 Nov 2021 12:42:52 +0000
Message-ID: <141977.rc750232904@nixpkgs.nixlore.dev>
In-Reply-To: <141977.patch.fbe969c6c246@nixpkgs.nixlore.dev>
References: <141977@nixpkgs.nixlore.dev> <141977.patch.fbe969c6c246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141977#discussion_r750232904
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/synology-drive/default.nix b/pkgs/applications/networking/synology-drive/default.nix
> @@ -0,0 +1,44 @@
> +{ lib, qt5, fetchurl, autoPatchelfHook, dpkg, glibc, gnome }:
> +
> +qt5.mkDerivation rec {

```suggestion
{ lib, fetchurl, autoPatchelfHook, dpkg, glibc, gnome }:

mkDerivation rec {
```
