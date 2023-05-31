From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adguardian: init at 1.2.0
Date: Wed, 31 May 2023 15:01:31 +0000
Message-ID: <235178.rc1211864475@nixpkgs.nixlore.dev>
In-Reply-To: <235178.patch.bf8f100570f6@nixpkgs.nixlore.dev>
References: <235178@nixpkgs.nixlore.dev> <235178.patch.bf8f100570f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235178#discussion_r1211864475
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/adguardian/default.nix b/pkgs/applications/networking/adguardian/default.nix
> @@ -0,0 +1,22 @@
> +{ lib, fetchFromGitHub, rustPlatform }:

```suggestion
{ lib, rustPlatform, fetchFromGitHub, stdenv, darwin }:
```
