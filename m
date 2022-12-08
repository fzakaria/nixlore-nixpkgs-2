From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sbclPackages: fix build of Qt4 binding libraries
Date: Thu, 08 Dec 2022 22:37:18 +0000
Message-ID: <195393.rc1043888986@nixpkgs.nixlore.dev>
In-Reply-To: <195393.patch.d7ea3d708bf0@nixpkgs.nixlore.dev>
References: <195393@nixpkgs.nixlore.dev> <195393.patch.d7ea3d708bf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195393#discussion_r1043888986
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/smokegen/default.nix b/pkgs/development/libraries/smokegen/default.nix
> @@ -0,0 +1,21 @@
> +{ pkgs, lib, ... }:

there's some issues in these 2 packages, i've fixed them in https://github.com/NixOS/nixpkgs/pull/205201
