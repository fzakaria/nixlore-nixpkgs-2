From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] m4acut: Init at 0.1.2
Date: Tue, 26 Jan 2021 00:37:12 +0000
Message-ID: <110660.rc564136182@nixpkgs.nixlore.dev>
In-Reply-To: <110660.patch.22075f6e11df@nixpkgs.nixlore.dev>
References: <110660@nixpkgs.nixlore.dev> <110660.patch.22075f6e11df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110660#discussion_r564136182
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/m4acut/default.nix b/pkgs/applications/audio/m4acut/default.nix
> @@ -0,0 +1,23 @@
> +{ lib, stdenv, autoreconfHook, fetchFromGitHub, l-smash }:
> +stdenv.mkDerivation rec {

```suggestion
{ lib, stdenv, autoreconfHook, fetchFromGitHub, l-smash }:

stdenv.mkDerivation rec {
```
