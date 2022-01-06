From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] qscintilla: fix build on darwin
Date: Thu, 06 Jan 2022 09:24:29 +0000
Message-ID: <150595.rc779408089@nixpkgs.nixlore.dev>
In-Reply-To: <150595.patch.a98370af81bd@nixpkgs.nixlore.dev>
References: <150595@nixpkgs.nixlore.dev> <150595.patch.a98370af81bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150595#discussion_r779408089
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
> @@ -9,6 +9,7 @@
>  { lib
>  , pkgs
>  , qt5
> +, stdenv

This is not needed anymore.
