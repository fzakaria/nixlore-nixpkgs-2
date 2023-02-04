From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: Allow an "anonymous" module with key in disabledModules
Date: Sat, 04 Feb 2023 00:28:59 +0000
Message-ID: <211855.rc1096405571@nixpkgs.nixlore.dev>
In-Reply-To: <211855.rc1096181309@nixpkgs.nixlore.dev>
References: <211855@nixpkgs.nixlore.dev> <211855.rc1096181309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211855#discussion_r1096405571
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/modules/disable-module-with-key.nix b/lib/tests/modules/disable-module-with-key.nix
> @@ -0,0 +1,34 @@
> +{ lib, ... }:
> +let
> +  inherit (lib) mkOption types;
> +
> +  moduleWithKey = {
> +    key = __curPos.file + "#moduleWithKey";

Oh neat, that makes a lot of sense
