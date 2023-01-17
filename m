From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torq: init at 0.16.9
Date: Tue, 17 Jan 2023 23:18:33 +0000
Message-ID: <211293.rc1072924818@nixpkgs.nixlore.dev>
In-Reply-To: <211293.patch.2dfd7d22c668@nixpkgs.nixlore.dev>
References: <211293@nixpkgs.nixlore.dev> <211293.patch.2dfd7d22c668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211293#discussion_r1072924818
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/torq/default.nix b/pkgs/applications/blockchains/torq/default.nix
> @@ -0,0 +1,31 @@
> +{ lib, buildGoModule, fetchFromGitHub }:

```suggestion
{ lib
, buildGoModule
, fetchFromGitHub }:

```
