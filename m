From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libnut: init at unstable-2020-11-06
Date: Sun, 18 Jun 2023 23:48:54 +0000
Message-ID: <194104.rc1233408802@nixpkgs.nixlore.dev>
In-Reply-To: <194104.patch.e01226be9ebb@nixpkgs.nixlore.dev>
References: <194104@nixpkgs.nixlore.dev> <194104.patch.e01226be9ebb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194104#discussion_r1233408802
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libnut/default.nix b/pkgs/development/libraries/libnut/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, lib, fetchgit }:

Usually people put a space here, or even better:

```suggestion
{ stdenv
, lib
, fetchgit
}:
```
