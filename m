From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] himalaya: init at 0.2.6
Date: Mon, 19 Apr 2021 09:37:01 +0000
Message-ID: <119852.rc615694522@nixpkgs.nixlore.dev>
In-Reply-To: <119852.patch.41f00c89185c@nixpkgs.nixlore.dev>
References: <119852@nixpkgs.nixlore.dev> <119852.patch.41f00c89185c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119852#discussion_r615694522
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/himalaya/default.nix b/pkgs/applications/networking/mailreaders/himalaya/default.nix
> @@ -0,0 +1,40 @@
> +{ lib, stdenv, rustPlatform, fetchFromGitHub, openssl, pkgconfig, installShellFiles }:

`pkgconfig` is an alias of `pkg-config`.

```suggestion
{ lib, stdenv, rustPlatform, fetchFromGitHub, openssl, pkg-config, installShellFiles }:
```
