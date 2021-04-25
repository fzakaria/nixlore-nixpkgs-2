From: "seb314" <seb314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] matrix-commander: init at unstable-2021-04-18
Date: Sun, 25 Apr 2021 21:00:02 +0000
Message-ID: <119895.rc619877282@nixpkgs.nixlore.dev>
In-Reply-To: <119895.rc616878004@nixpkgs.nixlore.dev>
References: <119895@nixpkgs.nixlore.dev> <119895.rc616878004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119895#discussion_r619877282
X-GitHub-Login: seb314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/matrix-commander/default.nix b/pkgs/applications/networking/instant-messengers/matrix-commander/default.nix
> @@ -0,0 +1,36 @@
> +{ pkgs, fetchFromGitHub, lib }:

I also added stdenv in order to get mkDerivation -- or is there a better way to do that?
