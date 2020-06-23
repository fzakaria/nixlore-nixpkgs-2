From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos-generate-config: add Rust stub with tests
Date: Tue, 23 Jun 2020 19:46:24 +0000
Message-ID: <91353.rc444466022@nixpkgs.nixlore.dev>
In-Reply-To: <91353.rc444463212@nixpkgs.nixlore.dev>
References: <91353@nixpkgs.nixlore.dev> <91353.rc444463212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91353#discussion_r444466022
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config/default.nix b/nixos/modules/installer/tools/nixos-generate-config/default.nix
> @@ -0,0 +1,79 @@
> +with import <nixpkgs> {};

Ideally this should be some sort of `callPackage` invocation rather than re-importing nixpkgs.
I might add a shell.nix convenience wrapper though for incremental compilation.
