From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinystatus: init at unstable-2021-07-09
Date: Tue, 10 May 2022 19:55:34 +0000
Message-ID: <172373.rc869628827@nixpkgs.nixlore.dev>
In-Reply-To: <172373.patch.294742618e53@nixpkgs.nixlore.dev>
References: <172373@nixpkgs.nixlore.dev> <172373.patch.294742618e53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172373#discussion_r869628827
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/tinystatus/default.nix b/pkgs/tools/networking/tinystatus/default.nix
> @@ -0,0 +1,20 @@
> +{ lib, stdenv, writeShellScriptBin, fetchFromGitHub }:
> +fetchFromGitHub {

```suggestion
let
  pname = "tinystatus";
  version = "unstable-2021-07-09";
in fetchFromGitHub {
  name = "${pname}-${version}";

```
