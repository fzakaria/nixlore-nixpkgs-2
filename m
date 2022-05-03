From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autorestic: 1.5.8 -> 1.7.1
Date: Tue, 03 May 2022 03:19:41 +0000
Message-ID: <171303.rc863364331@nixpkgs.nixlore.dev>
In-Reply-To: <171303.patch.493c9e0d860c@nixpkgs.nixlore.dev>
References: <171303@nixpkgs.nixlore.dev> <171303.patch.493c9e0d860c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171303#discussion_r863364331
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/autorestic/default.nix b/pkgs/tools/backup/autorestic/default.nix
> @@ -1,17 +1,17 @@
> -{ lib, fetchFromGitHub, installShellFiles, buildGoModule }:
> +{ lib, fetchFromGitHub, installShellFiles, buildGo118Module }:

rather than swapping buildGoModule here, you could do it in all-packages similar to https://github.com/NixOS/nixpkgs/pull/165041/files#diff-ab5748dc9567516fefba8344056b51ec1866adeace380f46e58a7af3d619ea22
