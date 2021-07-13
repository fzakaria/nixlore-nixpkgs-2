From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xvfb-run: fix dead link
Date: Tue, 13 Jul 2021 14:17:24 +0000
Message-ID: <130081.rc668808495@nixpkgs.nixlore.dev>
In-Reply-To: <130081.rc668643142@nixpkgs.nixlore.dev>
References: <130081@nixpkgs.nixlore.dev> <130081.rc668643142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130081#discussion_r668808495
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/xvfb-run/default.nix b/pkgs/tools/misc/xvfb-run/default.nix
> @@ -3,8 +3,7 @@
>  let
>    xvfb-run = fetchurl {
>      name = "xvfb-run";
> -    # https://git.archlinux.org/svntogit/packages.git/?h=packages/xorg-server
> -    url = "https://git.archlinux.org/svntogit/packages.git/plain/trunk/xvfb-run?h=packages/xorg-server&id=9cb733cefa92af3fca608fb051d5251160c9bbff";
> +    url = "https://raw.githubusercontent.com/archlinux/svntogit-packages/d91437898649f9342c6582cc6f5e9eecef67b7e6/xorg-server/trunk/xvfb-run";

See https://github.com/NixOS/nixpkgs/pull/74499#issuecomment-559536327 for the history of the file. We also talked a bit about trying to push xvfb-run into Xorg proper upstream but nobody found a time to do it yet.
