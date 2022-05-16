From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emscriptenStdenv: create writable cache directory
Date: Mon, 16 May 2022 13:48:26 +0000
Message-ID: <172207.rc873750506@nixpkgs.nixlore.dev>
In-Reply-To: <172207.rc873266911@nixpkgs.nixlore.dev>
References: <172207@nixpkgs.nixlore.dev> <172207.rc873266911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172207#discussion_r873750506
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/em-modules/generic/default.nix b/pkgs/development/em-modules/generic/default.nix
> @@ -1,4 +1,4 @@
> -{ pkgs, lib, emscripten, python2 }:
> +{ pkgs, lib, emscripten, python }:

`python` is an alias to `python2` so thats why im asking

if it should be python3 then it should be `python3`
