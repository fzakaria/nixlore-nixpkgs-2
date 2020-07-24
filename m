From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osqp: init at 0.6.0
Date: Fri, 24 Jul 2020 14:48:10 +0000
Message-ID: <93703.rc460100358@nixpkgs.nixlore.dev>
In-Reply-To: <93703.rc460072524@nixpkgs.nixlore.dev>
References: <93703@nixpkgs.nixlore.dev> <93703.rc460072524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93703#discussion_r460100358
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/osqp/default.nix b/pkgs/development/libraries/science/math/osqp/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, fetchFromGitHub, cmake, lib }:
> +
> +stdenv.mkDerivation {
> +  pname = "osqp";
> +  version = "2020-07-17";

I disagree. I would expect there's a reason for their branching/release schedule. If there's a hard reason why you want/need the new version, I'm happy to listen, but in general I prefer using the tagged release if possible.
