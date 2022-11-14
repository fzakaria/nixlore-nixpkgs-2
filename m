From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustic-rs: init at 0.3.2
Date: Mon, 14 Nov 2022 09:49:51 +0000
Message-ID: <201135.rc1021282868@nixpkgs.nixlore.dev>
In-Reply-To: <201135.patch.b676b764e7de@nixpkgs.nixlore.dev>
References: <201135@nixpkgs.nixlore.dev> <201135.patch.b676b764e7de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201135#discussion_r1021282868
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/rustic-rs/default.nix b/pkgs/tools/backup/rustic-rs/default.nix
> @@ -0,0 +1,24 @@
> +{lib, fetchFromGitHub, rustPlatform}:

Nit:

```suggestion
{ lib, fetchFromGitHub, rustPlatform }:
```
