From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eukleides: Fix build, expose tex package
Date: Fri, 14 May 2021 22:25:40 +0000
Message-ID: <122322.rc632841776@nixpkgs.nixlore.dev>
In-Reply-To: <122322.patch.06e7dc2f436d@nixpkgs.nixlore.dev>
References: <122322@nixpkgs.nixlore.dev> <122322.patch.06e7dc2f436d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122322#discussion_r632841776
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/eukleides/default.nix b/pkgs/applications/science/math/eukleides/default.nix
> @@ -34,4 +65,4 @@ stdenv.mkDerivation {
>      platforms = lib.platforms.linux;

It turns out we can build this on Darwin with a minimal patch (replace gcc with clang), but in the interest of fixing the Hydra failure, let's not do this here. I'll send another PR after this is merged.
