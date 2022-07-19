From: "aiotter" <aiotter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] blesh: init at 2022-07-24
Date: Tue, 19 Jul 2022 00:46:27 +0000
Message-ID: <181963.rc923966470@nixpkgs.nixlore.dev>
In-Reply-To: <181963.rc923959178@nixpkgs.nixlore.dev>
References: <181963@nixpkgs.nixlore.dev> <181963.rc923959178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181963#discussion_r923966470
X-GitHub-Login: aiotter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/ble.sh/default.nix b/pkgs/shells/bash/ble.sh/default.nix
> @@ -0,0 +1,33 @@
> +{ lib, stdenv, git, fetchgit }:
> +
> +stdenv.mkDerivation {
> +  name = "ble.sh";
> +  version = "0.3.3";
> +
> +  nativeBuildInputs = [ git ];

On latest unstable ble.sh it is used to ensure submodule is fetched. v0.3.3 does not require it thou.
