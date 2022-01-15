From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add yex-lang language interpreter
Date: Sat, 15 Jan 2022 21:16:15 +0000
Message-ID: <154155.rc785352847@nixpkgs.nixlore.dev>
In-Reply-To: <154155.patch.e56c5170923a@nixpkgs.nixlore.dev>
References: <154155@nixpkgs.nixlore.dev> <154155.patch.e56c5170923a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154155#discussion_r785352847
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/yex-lang/default.nix b/pkgs/development/interpreters/yex-lang/default.nix
> @@ -0,0 +1,22 @@
> +{ lib, rustPlatform, fetchFromGitHub }:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "yex-lang";
> +  version = "unstable-2021-12-25";
> +  src = fetchFromGitHub {

```suggestion

  src = fetchFromGitHub {
```
