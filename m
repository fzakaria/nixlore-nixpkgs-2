From: "attila-lendvai" <attila-lendvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bee: init at 0.4.2
Date: Sat, 23 Jan 2021 14:49:51 +0000
Message-ID: <109393.rc563161263@nixpkgs.nixlore.dev>
In-Reply-To: <109393.rc563158549@nixpkgs.nixlore.dev>
References: <109393@nixpkgs.nixlore.dev> <109393.rc563158549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109393#discussion_r563161263
X-GitHub-Login: attila-lendvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/bee/bee.nix b/pkgs/applications/networking/bee/bee.nix
> @@ -0,0 +1,79 @@
> +{ version ? "release", stdenv, lib, fetchFromGitHub, buildGoModule, coreutils }:

i'm planning to use Nix to eventually set up bee tests on clusters.

it's also in a flux and running `unstable` sometimes is desirable.
