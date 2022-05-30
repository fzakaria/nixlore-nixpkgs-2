From: "renesat" <renesat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warpd: init at 1.2.2
Date: Mon, 30 May 2022 10:32:20 +0000
Message-ID: <171304.rc884680391@nixpkgs.nixlore.dev>
In-Reply-To: <171304.rc883860404@nixpkgs.nixlore.dev>
References: <171304@nixpkgs.nixlore.dev> <171304.rc883860404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171304#discussion_r884680391
X-GitHub-Login: renesat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/accessibility/warpd/default.nix b/pkgs/applications/accessibility/warpd/default.nix
> @@ -0,0 +1,41 @@
> +{ waylandBuild ? false, lib, fetchurl, stdenv, xorg, installShellFiles, cairo

No. Only wayland or X11. This is controlled only by the PLATFORM environment variable - "wayland" or "macos". If other - X11.
