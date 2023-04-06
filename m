From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cannelloni: init at 1.1.0
Date: Thu, 06 Apr 2023 03:11:03 +0000
Message-ID: <222367.rc1159240448@nixpkgs.nixlore.dev>
In-Reply-To: <222367.patch.d9a45f203438@nixpkgs.nixlore.dev>
References: <222367@nixpkgs.nixlore.dev> <222367.patch.d9a45f203438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222367#discussion_r1159240448
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/cannelloni/default.nix b/pkgs/os-specific/linux/cannelloni/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, lib, pkgs, sctpSupport ? true, ... }:
> +stdenv.mkDerivation rec {
> +  pname = "cannelloni";
> +  version = "1.0.0";
> +  src = pkgs.fetchFromGitHub {

```suggestion
  src = fetchFromGitHub {
```
