From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ticker: init at 2.4.0
Date: Sat, 06 Feb 2021 21:32:36 +0000
Message-ID: <112167.rc571492352@nixpkgs.nixlore.dev>
In-Reply-To: <112167.patch.dcbb218c0c5d@nixpkgs.nixlore.dev>
References: <112167@nixpkgs.nixlore.dev> <112167.patch.dcbb218c0c5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112167#discussion_r571492352
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ticker/default.nix b/pkgs/applications/misc/ticker/default.nix
> @@ -0,0 +1,22 @@
> +{ lib, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule rec {
> +  pname = "ticker";
> +  version = "2.4.0";

The latest release is [3.0.0](https://github.com/achannarasappa/ticker/releases/tag/v3.0.0).
