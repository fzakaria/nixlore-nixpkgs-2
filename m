From: "muscaln" <muscaln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] selectdefaultapplication: init at unstable-2021-08-12
Date: Sat, 28 May 2022 13:14:14 +0000
Message-ID: <174354.rc884133796@nixpkgs.nixlore.dev>
In-Reply-To: <174354.patch.a3c07319800c@nixpkgs.nixlore.dev>
References: <174354@nixpkgs.nixlore.dev> <174354.patch.a3c07319800c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174354#discussion_r884133796
X-GitHub-Login: muscaln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/selectdefaultapplication/default.nix b/pkgs/applications/misc/selectdefaultapplication/default.nix
> @@ -0,0 +1,38 @@
> +{ mkDerivation, lib, fetchFromGitHub, qmake, hicolor-icon-theme, qtbase }:

```suggestion
{ stdenv, lib, fetchFromGitHub, qmake, qtbase }:
```
