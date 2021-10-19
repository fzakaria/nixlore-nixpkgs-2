From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uwufetch: init at 1.7
Date: Tue, 19 Oct 2021 12:33:08 +0000
Message-ID: <142123.rc731815525@nixpkgs.nixlore.dev>
In-Reply-To: <142123.patch.a2cd9adfe700@nixpkgs.nixlore.dev>
References: <142123@nixpkgs.nixlore.dev> <142123.patch.a2cd9adfe700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142123#discussion_r731815525
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/uwufetch/default.nix b/pkgs/tools/misc/uwufetch/default.nix
> @@ -0,0 +1,44 @@
> +{ stdenv, lib, fetchFromGitHub, fetchpatch, makeWrapper, viu }:

> [Arguments should be listed in the order they are used, with the exception of `lib`, which always goes first.](https://nixos.org/manual/nixpkgs/unstable/#sec-syntax)

```suggestion
{ lib, stdenv, fetchFromGitHub, fetchpatch, makeWrapper, viu }:
```
