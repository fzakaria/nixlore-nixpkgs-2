From: "gspia" <gspia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kitsas: init at 2.3
Date: Sun, 07 Mar 2021 09:56:20 +0000
Message-ID: <115270.rc589004376@nixpkgs.nixlore.dev>
In-Reply-To: <115270.rc588908794@nixpkgs.nixlore.dev>
References: <115270@nixpkgs.nixlore.dev> <115270.rc588908794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115270#discussion_r589004376
X-GitHub-Login: gspia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/kitsas/default.nix b/pkgs/applications/office/kitsas/default.nix
> @@ -0,0 +1,47 @@
> +{ lib, mkDerivation, fetchFromGitHub, qmake, qtsvg, qtcreator, libsForQt5, libzip, pkg-config  }:

Removed libsForQt5 and added poppler.
