From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygltf: inline in draco
Date: Sun, 25 Jun 2023 13:49:57 +0000
Message-ID: <239641.rc1241186682@nixpkgs.nixlore.dev>
In-Reply-To: <239641.patch.fc46c32f4552@nixpkgs.nixlore.dev>
References: <239641@nixpkgs.nixlore.dev> <239641.patch.fc46c32f4552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239641#discussion_r1241186682
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tinygltf/default.nix b/pkgs/development/libraries/tinygltf/default.nix
> @@ -1,30 +0,0 @@
> -{ lib

Don't remove this file. Move it to `draco/tinygltf.nix`.
