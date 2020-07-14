From: "penguwin" <penguwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knoxite: init at 2020-06-15
Date: Tue, 14 Jul 2020 13:13:02 +0000
Message-ID: <92809.rc454345639@nixpkgs.nixlore.dev>
In-Reply-To: <92809.rc453315857@nixpkgs.nixlore.dev>
References: <92809@nixpkgs.nixlore.dev> <92809.rc453315857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92809#discussion_r454345639
X-GitHub-Login: penguwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/knoxite/default.nix b/pkgs/tools/backup/knoxite/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule rec {
> +  pname = "knoxite";
> +  version = "git-2020-06-15";

Applied change as requested
