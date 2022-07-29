From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] indi: update and fix dependencies
Date: Fri, 29 Jul 2022 02:12:21 +0000
Message-ID: <176839.rc932809730@nixpkgs.nixlore.dev>
In-Reply-To: <176839.patch.bf74baa87a65@nixpkgs.nixlore.dev>
References: <176839@nixpkgs.nixlore.dev> <176839.patch.bf74baa87a65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176839#discussion_r932809730
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/fxload/default.nix b/pkgs/os-specific/linux/fxload/default.nix
> @@ -1,22 +1,14 @@
> -{lib, stdenv, fetchurl}:
> +{lib, stdenv, fetchgit}:

```suggestion
{lib, stdenv, fetchurl}:
```
