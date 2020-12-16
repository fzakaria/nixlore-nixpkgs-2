From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.git-when-merged: init at 1.2.0
Date: Wed, 16 Dec 2020 13:41:16 +0000
Message-ID: <107012.rc544306237@nixpkgs.nixlore.dev>
In-Reply-To: <107012.rc544142244@nixpkgs.nixlore.dev>
References: <107012@nixpkgs.nixlore.dev> <107012.rc544142244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107012#discussion_r544306237
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-when-merged/default.nix b/pkgs/applications/version-management/git-and-tools/git-when-merged/default.nix
> @@ -0,0 +1,38 @@
> +{ stdenv, fetchFromGitHub, python }:

Works fine with Python3! Thanks for catching that.
