From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/owncast: init at 0.0.8
Date: Sat, 11 Sep 2021 13:45:59 +0000
Message-ID: <136233.rc706615171@nixpkgs.nixlore.dev>
In-Reply-To: <136233.patch.f0796912bc16@nixpkgs.nixlore.dev>
References: <136233@nixpkgs.nixlore.dev> <136233.patch.f0796912bc16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136233#discussion_r706615171
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/owncast/default.nix b/pkgs/servers/owncast/default.nix
> @@ -0,0 +1,41 @@
> +{ lib, buildGoModule, fetchFromGitHub, bash, which, ffmpeg, makeWrapper, ... }:

Missing from `all-packages.nix`. Fixed in https://github.com/NixOS/nixpkgs/commit/2e3220d65faaaa236a6ca1916f9ba95d6467fa80.
