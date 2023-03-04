From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obsidian-export: init at 22.11.0
Date: Sat, 04 Mar 2023 00:34:59 +0000
Message-ID: <219334.rc1125168840@nixpkgs.nixlore.dev>
In-Reply-To: <219334.patch.255613063f1a@nixpkgs.nixlore.dev>
References: <219334@nixpkgs.nixlore.dev> <219334.patch.255613063f1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219334#discussion_r1125168840
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/obsidian-export/default.nix b/pkgs/applications/misc/obsidian-export/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, rustPlatform, fetchgit }:
> +rustPlatform.buildRustPackage rec {

```suggestion
{ lib, rustPlatform, fetchFromGitHub }:

rustPlatform.buildRustPackage rec {
```
