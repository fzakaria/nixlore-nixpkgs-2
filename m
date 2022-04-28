From: "duckpuppy" <duckpuppy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: topgrade fails to build on darwin x86_64
Date: Thu, 28 Apr 2022 02:35:40 +0000
Message-ID: <170640.c1111677134@nixpkgs.nixlore.dev>
In-Reply-To: <170640@nixpkgs.nixlore.dev>
References: <170640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170640#issuecomment-1111677134
X-GitHub-Login: duckpuppy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the original buildInputs was `buildInputs = lib.optional stdenv.isDarwin Foundation;`, so while I could have used `++` to add to it, I just copied the original and added Cocoa to it.

Original code: https://github.com/NixOS/nixpkgs/blob/fc8ee3fc7e4e7bbce7357db71b05cee1d3155344/pkgs/tools/misc/topgrade/default.nix#L16

Either way, there's still compile errors.
