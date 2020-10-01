From: "AluisioASG" <AluisioASG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aribb25: init at 0.2.7
Date: Thu, 01 Oct 2020 21:30:06 +0000
Message-ID: <96553.rc498522870@nixpkgs.nixlore.dev>
In-Reply-To: <96553.patch.954cf0795c74@nixpkgs.nixlore.dev>
References: <96553@nixpkgs.nixlore.dev> <96553.patch.954cf0795c74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96553#discussion_r498522870
X-GitHub-Login: AluisioASG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/aribb25/default.nix b/pkgs/development/libraries/aribb25/default.nix
> @@ -0,0 +1,37 @@
> +{ stdenv, fetchFromGitLab, fetchpatch, autoreconfHook, pkgconfig, pcsclite

`nixpkgs-fmt` suggests splitting this one per line since it's already multiple lines:
```suggestion
{ stdenv
, fetchFromGitLab
, fetchpatch
, autoreconfHook
, pkgconfig
, pcsclite
```
