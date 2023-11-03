From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp-terminal: init at 0.2023.11.07.08.02.stable_00
Date: Fri, 03 Nov 2023 14:33:52 +0000
Message-ID: <242041.rc1381782570@nixpkgs.nixlore.dev>
In-Reply-To: <242041@nixpkgs.nixlore.dev>
References: <242041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242041#discussion_r1381782570
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/warp-terminal/default.nix b/pkgs/applications/terminal-emulators/warp-terminal/default.nix
> @@ -0,0 +1,35 @@
> +{ lib
> +, stdenvNoCC
> +, fetchurl
> +, undmg
> +}:
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "warp-terminal";
> +  version = "0.2023.07.04.08.03.stable_02";

v0.2023.10.31.08.03.stable_02 has been released by now.
