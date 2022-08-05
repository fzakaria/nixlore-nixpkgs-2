From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sipexer: init at 1.0.3
Date: Fri, 05 Aug 2022 18:02:59 +0000
Message-ID: <185278.rc939050357@nixpkgs.nixlore.dev>
In-Reply-To: <185278.patch.1b95fca0bb16@nixpkgs.nixlore.dev>
References: <185278@nixpkgs.nixlore.dev> <185278.patch.1b95fca0bb16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185278#discussion_r939050357
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/sipexer/default.nix b/pkgs/tools/networking/sipexer/default.nix
> @@ -0,0 +1,26 @@
> +{ buildGoModule
> +, fetchFromGitHub
> +, lib
> +}:

Can you put `lib` first in the `callPackage` args? Looks good otherwise, thank you!

```suggestion
{ lib
, buildGoModule
, fetchFromGitHub
}:
```
