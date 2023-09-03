From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wonderdraft: init at 1.1.7.3
Date: Sun, 03 Sep 2023 13:36:34 +0000
Message-ID: <253035.rc1314260591@nixpkgs.nixlore.dev>
In-Reply-To: <253035.r1608528528@nixpkgs.nixlore.dev>
References: <253035@nixpkgs.nixlore.dev> <253035.r1608528528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253035#discussion_r1314260591
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/wonderdraft/default.nix b/pkgs/applications/graphics/wonderdraft/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +, libGL
> +, alsa-lib
> +, pulseaudio
> +, fetchurl
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name = "wonderdraft-${version}";

Use `pname = "wonderdraft";`
