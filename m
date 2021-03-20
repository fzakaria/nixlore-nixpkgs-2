From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kodi.packages.jellyfin: init at 0.7.1, a few fixups
Date: Sat, 20 Mar 2021 15:04:55 +0000
Message-ID: <117034.rc598121980@nixpkgs.nixlore.dev>
In-Reply-To: <117034.patch.d9b776a3a26a@nixpkgs.nixlore.dev>
References: <117034@nixpkgs.nixlore.dev> <117034.patch.d9b776a3a26a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117034#discussion_r598121980
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi-packages/kodi-six/default.nix b/pkgs/applications/video/kodi-packages/kodi-six/default.nix
> @@ -0,0 +1,22 @@
> +{ lib, buildKodiAddon, fetchzip, addonUpdateScript }:
> +buildKodiAddon rec {

```suggestion
{ lib, buildKodiAddon, fetchzip, addonUpdateScript }:

buildKodiAddon rec {
```
