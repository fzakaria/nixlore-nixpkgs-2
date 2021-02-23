From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bdfresize: init at 1.5
Date: Tue, 23 Feb 2021 19:59:24 +0000
Message-ID: <114156.rc581347637@nixpkgs.nixlore.dev>
In-Reply-To: <114156.patch.d4b3932c4433@nixpkgs.nixlore.dev>
References: <114156@nixpkgs.nixlore.dev> <114156.patch.d4b3932c4433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114156#discussion_r581347637
X-GitHub-Login: fabaff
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

For 20 years there was no new release. I'm wondering if there are no alternatives around which are maintained.
