From: "icyrockcom" <icyrockcom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuse-archive: init at 0.1.14
Date: Sun, 09 Jul 2023 00:15:29 +0000
Message-ID: <242304.rc1257389447@nixpkgs.nixlore.dev>
In-Reply-To: <242304.rc1257383047@nixpkgs.nixlore.dev>
References: <242304@nixpkgs.nixlore.dev> <242304.rc1257383047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242304#discussion_r1257389447
X-GitHub-Login: icyrockcom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/fuse-archive/default.nix b/pkgs/tools/filesystems/fuse-archive/default.nix
> @@ -0,0 +1,45 @@
> +{ lib
> +, pkgs

Just so I know for the future - what's the reason for not using `pkgs`? If you have a link I can read more about it, please let me know.
