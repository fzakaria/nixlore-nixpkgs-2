From: "musfay" <musfay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sx: init at 2.1.7
Date: Sat, 10 Jul 2021 06:12:15 +0000
Message-ID: <129816.rc667297465@nixpkgs.nixlore.dev>
In-Reply-To: <129816.patch.6c3c1e46a2a9@nixpkgs.nixlore.dev>
References: <129816@nixpkgs.nixlore.dev> <129816.patch.6c3c1e46a2a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129816#discussion_r667297465
X-GitHub-Login: musfay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/sx/default.nix b/pkgs/tools/X11/sx/default.nix
> @@ -0,0 +1,36 @@
> +{ coreutils, fetchFromGitHub, lib, stdenv, util-linux, xauth, xorgserver }:

```suggestion
{ coreutils, fetchFromGitHub, makeWrapper, lib, stdenv, util-linux, xauth, xorgserver }:
```
