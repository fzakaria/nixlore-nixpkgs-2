From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] natron: 2.3.15 -> 2.4.0
Date: Mon, 28 Jun 2021 21:36:01 +0000
Message-ID: <121212.rc660132908@nixpkgs.nixlore.dev>
In-Reply-To: <121212.patch.2275ca80a8ac@nixpkgs.nixlore.dev>
References: <121212@nixpkgs.nixlore.dev> <121212.patch.2275ca80a8ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121212#discussion_r660132908
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/natron/default.nix b/pkgs/applications/video/natron/default.nix
> @@ -1,21 +1,21 @@
>  { lib, stdenv, fetchurl, qt4, pkg-config, boost, expat, cairo, python2Packages,

Can we remove python2?
