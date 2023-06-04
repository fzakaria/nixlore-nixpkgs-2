From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epilys-bb: init at unstable-2020-12-04
Date: Sun, 04 Jun 2023 01:09:26 +0000
Message-ID: <235799.rc1216013870@nixpkgs.nixlore.dev>
In-Reply-To: <235799.patch.626bf2b598ff@nixpkgs.nixlore.dev>
References: <235799@nixpkgs.nixlore.dev> <235799.patch.626bf2b598ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235799#discussion_r1216013870
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/epilys-bb/default.nix b/pkgs/tools/system/epilys-bb/default.nix
> @@ -0,0 +1,22 @@
> +{ lib, stdenv, fetchFromGitHub, rustPlatform, installShellFiles }:

```suggestion
{ lib, fetchFromGitHub, rustPlatform }:
```

Unused imports :)
