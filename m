From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: 0.4.4 -> 0.5.0
Date: Tue, 26 Jan 2021 13:33:20 +0000
Message-ID: <110837.rc564511755@nixpkgs.nixlore.dev>
In-Reply-To: <110837@nixpkgs.nixlore.dev>
References: <110837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110837#discussion_r564511755
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/nightly.nix b/pkgs/applications/editors/neovim/nightly.nix
> @@ -0,0 +1,143 @@
> +{ lib, stdenv, fetchFromGitHub, cmake, gettext, msgpack, libtermkey, libiconv

Except for the `tree-sitter` portions this is essentially copy-paste of `default.nix`
