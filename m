From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] omini-gtk-theme: init at unstable-2021-03-30
Date: Fri, 05 Aug 2022 01:05:11 +0000
Message-ID: <184020.rc938362718@nixpkgs.nixlore.dev>
In-Reply-To: <184020.patch.bdceffb417bf@nixpkgs.nixlore.dev>
References: <184020@nixpkgs.nixlore.dev> <184020.patch.bdceffb417bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184020#discussion_r938362718
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/omni-theme-gtk/default.nix b/pkgs/data/themes/omni-theme-gtk/default.nix
> @@ -0,0 +1,36 @@
> +{ lib, stdenv, fetchFromGitHub, gtk-engine-murrine }:
> +
> +let
> +  themeName = "Omni";
> +in
> +stdenv.mkDerivation {
> +  pname = "dracula-theme";
> +  version = "unstable";

```suggestion
  pname = "omni-gtk-theme";
  version = "unstable-2021-03-30";
```
