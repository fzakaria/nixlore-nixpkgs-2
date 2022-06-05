From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anime-downloader: init at 5.0.14
Date: Sun, 05 Jun 2022 13:38:09 +0000
Message-ID: <176331.rc889693815@nixpkgs.nixlore.dev>
In-Reply-To: <176331.rc889693126@nixpkgs.nixlore.dev>
References: <176331@nixpkgs.nixlore.dev> <176331.rc889693126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176331#discussion_r889693815
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/anime-downloader/default.nix b/pkgs/applications/video/anime-downloader/default.nix
> @@ -0,0 +1,60 @@
> +{ lib, python3Packages, aria2, mpv, nodejs }:
> +with python3Packages;
> +let
> +  pySmartDL = buildPythonPackage rec {

that's it, and ideally you put yourself maintainer of those 3 even if in practice people help eachother even when they are not maintainers
