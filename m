From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] binutils: symlink libraries and headers for "target" to lib/ and include/
Date: Sun, 12 Feb 2023 13:00:54 +0000
Message-ID: <213662.c1427027429@nixpkgs.nixlore.dev>
In-Reply-To: <213662@nixpkgs.nixlore.dev>
References: <213662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213662#issuecomment-1427027429
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke `pkgsMusl.pkgsStatic.buildPackages.binutils.bintools`, which is required for `pkgsMusl.pkgsStatic.busybox` ->  `pkgsMusl.nix`
