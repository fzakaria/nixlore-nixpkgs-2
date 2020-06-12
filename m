From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] micropro: init at 0.4
Date: Fri, 12 Jun 2020 07:40:50 +0000
Message-ID: <89689.rc439259050@nixpkgs.nixlore.dev>
In-Reply-To: <89689.patch.e46c68fd0e31@nixpkgs.nixlore.dev>
References: <89689@nixpkgs.nixlore.dev> <89689.patch.e46c68fd0e31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89689#discussion_r439259050
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/minipro/default.nix b/pkgs/development/tools/minipro/default.nix
> @@ -0,0 +1,49 @@
> +{ stdenv, installShellFiles, which, fetchgit, git, pkg-config, libusb1 }:

It doesn't look like you're using either `git` or `which`, and the package seems to compile fine without them.
