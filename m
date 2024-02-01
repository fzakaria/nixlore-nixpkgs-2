From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cro-mag-rally: init at 3.0.0
Date: Thu, 01 Feb 2024 22:59:02 +0000
Message-ID: <179978.rc1475277814@nixpkgs.nixlore.dev>
In-Reply-To: <179978.patch.a1fa666ff57e@nixpkgs.nixlore.dev>
References: <179978@nixpkgs.nixlore.dev> <179978.patch.a1fa666ff57e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179978#discussion_r1475277814
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cro-mag-rally/package.nix b/pkgs/by-name/cr/cro-mag-rally/package.nix
> @@ -0,0 +1,45 @@
> +{ lib, stdenv, fetchFromGitHub, SDL2, cmake, makeWrapper }:

nit: this would make diffs easier to read

```suggestion
{ lib
, stdenv
, fetchFromGitHub
, SDL2
, cmake
, makeWrapper
}:
```
