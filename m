From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riff: init at 1.0.0
Date: Tue, 06 Sep 2022 20:11:15 +0000
Message-ID: <190026.rc964125820@nixpkgs.nixlore.dev>
In-Reply-To: <190026.patch.f8d1a4b98184@nixpkgs.nixlore.dev>
References: <190026@nixpkgs.nixlore.dev> <190026.patch.f8d1a4b98184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190026#discussion_r964125820
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/riff/default.nix b/pkgs/development/tools/riff/default.nix
> @@ -0,0 +1,33 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, openssl
> +, pkg-config

```suggestion
, makeWrapper
, pkg-config
```
