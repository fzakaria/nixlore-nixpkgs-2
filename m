From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway-launcher-desktop: init at 1.5.4
Date: Thu, 10 Mar 2022 12:35:33 +0000
Message-ID: <163182.rc823672251@nixpkgs.nixlore.dev>
In-Reply-To: <163182.patch.fb4fe342b82b@nixpkgs.nixlore.dev>
References: <163182@nixpkgs.nixlore.dev> <163182.patch.fb4fe342b82b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163182#discussion_r823672251
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sway-launcher-desktop/default.nix b/pkgs/applications/misc/sway-launcher-desktop/default.nix
> @@ -0,0 +1,40 @@
> +{ stdenv, lib, pkgs, fzf, gawk, fetchFromGitHub, makeWrapper }:
> +stdenv.mkDerivation rec {
> +  pname = "sway-launcher-desktop";
> +  version = "1.5.4";
> +  src = fetchFromGitHub {

```suggestion
{ stdenv, lib, pkgs, fzf, gawk, fetchFromGitHub, makeWrapper }:

stdenv.mkDerivation rec {
  pname = "sway-launcher-desktop";
  version = "1.5.4";

  src = fetchFromGitHub {
```
