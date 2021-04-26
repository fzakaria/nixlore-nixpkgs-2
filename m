From: "evalexpr" <evalexpr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh-z: init at unstable-2021-02-15
Date: Mon, 26 Apr 2021 16:35:41 +0000
Message-ID: <120733.rc620463216@nixpkgs.nixlore.dev>
In-Reply-To: <120733.rc620436583@nixpkgs.nixlore.dev>
References: <120733@nixpkgs.nixlore.dev> <120733.rc620436583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120733#discussion_r620463216
X-GitHub-Login: evalexpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zsh-z/default.nix b/pkgs/shells/zsh/zsh-z/default.nix
> @@ -0,0 +1,29 @@
> +{ lib, stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "zsh-z";
> +  version = "2021-02-15";

Yeah I was thinking this too, will rename it
