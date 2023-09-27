From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] turso-cli: 0.82.0 -> 0.85.3
Date: Wed, 27 Sep 2023 21:20:17 +0000
Message-ID: <257627.rc1339231495@nixpkgs.nixlore.dev>
In-Reply-To: <257627.patch.5492b7e17df1@nixpkgs.nixlore.dev>
References: <257627@nixpkgs.nixlore.dev> <257627.patch.5492b7e17df1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257627#discussion_r1339231495
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/turso-cli/default.nix b/pkgs/development/tools/turso-cli/default.nix
> @@ -1,27 +1,35 @@
>  {
>    lib,
> -  buildGoModule,
> +  buildGo121Module,
>    fetchFromGitHub,
>  }:
> -buildGoModule rec {
> +buildGo121Module rec {

After https://github.com/NixOS/nixpkgs/pull/254878 we should be able to get away with using `buildGoModule`. Are you able to double check the requirement to explicitly call `buildGo121Module`?
