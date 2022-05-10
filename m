From: "MoritzBoehme" <MoritzBoehme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rbspy: 0.11.1 -> 0.12.1
Date: Tue, 10 May 2022 15:00:24 +0000
Message-ID: <172166.rc869349037@nixpkgs.nixlore.dev>
In-Reply-To: <172166.patch.9c573c083328@nixpkgs.nixlore.dev>
References: <172166@nixpkgs.nixlore.dev> <172166.patch.9c573c083328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172166#discussion_r869349037
X-GitHub-Login: MoritzBoehme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rbspy/default.nix b/pkgs/development/tools/rbspy/default.nix
> @@ -1,16 +1,16 @@
>  {rustPlatform, fetchFromGitHub, lib}:

> Arguments should be listed in the order they are used, with the exception of lib, which always goes first.

See: https://nixos.org/manual/nixpkgs/unstable/#sec-syntax
```suggestion
{ lib, rustPlatform, fetchFromGitHub }:
```
