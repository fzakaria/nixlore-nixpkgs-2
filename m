From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zee: init at `0.3.2`
Date: Sun, 07 Aug 2022 14:07:30 +0000
Message-ID: <185449.rc939673803@nixpkgs.nixlore.dev>
In-Reply-To: <185449.patch.22880e58edd8@nixpkgs.nixlore.dev>
References: <185449@nixpkgs.nixlore.dev> <185449.patch.22880e58edd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185449#discussion_r939673803
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/zee/default.nix b/pkgs/applications/editors/zee/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, stdenv, fetchFromGitHub, rustPlatform, openssl, pkg-config, Security }:

> [Arguments should be listed in the order they are used, with the exception of lib, which always goes first.](https://nixos.org/manual/nixpkgs/stable/#sec-syntax)

```suggestion
{ lib, rustPlatform, fetchFromGitHub, pkg-config, openssl, stdenv, Security }:
```
