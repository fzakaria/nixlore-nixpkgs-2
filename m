From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] faq: init at unstable-2022-01-09
Date: Tue, 04 Jul 2023 07:00:36 +0000
Message-ID: <170286.rc1251582287@nixpkgs.nixlore.dev>
In-Reply-To: <170286.patch.b6defcaf9591@nixpkgs.nixlore.dev>
References: <170286@nixpkgs.nixlore.dev> <170286.patch.b6defcaf9591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170286#discussion_r1251582287
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/faq/default.nix b/pkgs/development/tools/faq/default.nix
> @@ -0,0 +1,47 @@
> +{ buildGoModule, pkgs, lib, fetchFromGitHub }:

Also, it's common to use 1 line per argument:

```suggestion
{ lib
, buildGoModule
, fetchFromGitHub
}:
```

There's also some significance to the order of the arguments. Many people follow the rule of: "arguments should be ordered in the order of their usage in the expression, with the exception of `lib` which always comes 1st."
