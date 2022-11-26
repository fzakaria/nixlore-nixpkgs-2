From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nelua: init at 2022-11-20
Date: Sat, 26 Nov 2022 13:31:18 +0000
Message-ID: <202653.rc1032788176@nixpkgs.nixlore.dev>
In-Reply-To: <202653.patch.ca9f905b449b@nixpkgs.nixlore.dev>
References: <202653@nixpkgs.nixlore.dev> <202653.patch.ca9f905b449b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202653#discussion_r1032788176
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/nelua/default.nix b/pkgs/development/interpreters/nelua/default.nix
> @@ -0,0 +1,27 @@
> +{ lib, stdenv, fetchFromGitHub, luaPackages }:

`luaPackages` being an alias can get out of date when lua packages are overriden in an overlay. Using `lua.pkgs` instead reduces that risk
