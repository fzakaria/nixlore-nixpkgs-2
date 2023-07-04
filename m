From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpExtensions.blackfire: 1.87.2 -> 1.88.1
Date: Tue, 04 Jul 2023 20:48:30 +0000
Message-ID: <241543.rc1252349996@nixpkgs.nixlore.dev>
In-Reply-To: <241543.rc1252347494@nixpkgs.nixlore.dev>
References: <241543@nixpkgs.nixlore.dev> <241543.rc1252347494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241543#discussion_r1252349996
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/blackfire/php-probe.nix b/pkgs/development/tools/misc/blackfire/php-probe.nix
> @@ -129,7 +129,7 @@ stdenv.mkDerivation (finalAttrs: {
>          createUpdateable = path: _value:
>            lib.nameValuePair
>              (createName path)
> -            (finalAttrs.self.overrideAttrs (attrs: {
> +            (finalAttrs.overrideAttrs (attrs: {

TIL ! Thanks.
