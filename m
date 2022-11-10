From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yajsv: 1.4.0 -> 1.4.1
Date: Thu, 10 Nov 2022 15:49:09 +0000
Message-ID: <200544.rc1019314264@nixpkgs.nixlore.dev>
In-Reply-To: <200544.patch.6f337ad5093d@nixpkgs.nixlore.dev>
References: <200544@nixpkgs.nixlore.dev> <200544.patch.6f337ad5093d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200544#discussion_r1019314264
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/yajsv/default.nix b/pkgs/tools/misc/yajsv/default.nix
> @@ -1,24 +1,22 @@
>  { buildGoModule, fetchFromGitHub, lib }:
>  
> -let version = "1.4.0";
> -in buildGoModule {
> +buildGoModule rec {

I would prefer to leave the let binding intact. See https://nix.dev/anti-patterns/language#rec-expression
