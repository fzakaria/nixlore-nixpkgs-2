From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipper2: init at 1.2.2
Date: Fri, 16 Jun 2023 20:06:10 +0000
Message-ID: <236964.rc1232713964@nixpkgs.nixlore.dev>
In-Reply-To: <236964.patch.4e676ca6e1cb@nixpkgs.nixlore.dev>
References: <236964@nixpkgs.nixlore.dev> <236964.patch.4e676ca6e1cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236964#discussion_r1232713964
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/clipper2/0001-fix-pc-paths.patch b/pkgs/development/libraries/clipper2/0001-fix-pc-paths.patch
> @@ -0,0 +1,14 @@
> +diff --git a/Clipper2.pc.cmakein b/Clipper2.pc.cmakein
> +index 5632c93..0a5d6ba 100644
> +--- a/Clipper2.pc.cmakein

dunno if I commented this before, but
1. It should use [GNUInstallDirs](https://cmake.org/cmake/help/v3.27/module/GNUInstallDirs.html) module.
2. It should be upstreamed
