From: "malte-v" <malte-v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bdfresize: init at 1.5
Date: Thu, 05 May 2022 08:43:53 +0000
Message-ID: <114156.rc865681560@nixpkgs.nixlore.dev>
In-Reply-To: <114156.rc865458183@nixpkgs.nixlore.dev>
References: <114156@nixpkgs.nixlore.dev> <114156.rc865458183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114156#discussion_r865681560
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bdfresize/default.nix b/pkgs/tools/misc/bdfresize/default.nix
> @@ -0,0 +1,20 @@
> +{ lib, stdenv }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "bdfresize";
> +  version = "1.5";
> +
> +  src = fetchTarball {

fixed
