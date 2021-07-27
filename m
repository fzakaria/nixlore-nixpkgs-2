From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mergerfs: 2.32.4 -> 2.32.6
Date: Tue, 27 Jul 2021 08:56:19 +0000
Message-ID: <131636.rc677255493@nixpkgs.nixlore.dev>
In-Reply-To: <131636.patch.4b282cb759a4@nixpkgs.nixlore.dev>
References: <131636@nixpkgs.nixlore.dev> <131636.patch.4b282cb759a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131636#discussion_r677255493
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/mergerfs/tools.nix b/pkgs/tools/filesystems/mergerfs/tools.nix
> @@ -1,30 +1,36 @@
>  { lib, stdenv, fetchFromGitHub, coreutils, makeWrapper
> -, rsync, python3, pythonPackages }:
> +, rsync, python3Packages }:

```suggestion
, rsync, python3 }:
```
