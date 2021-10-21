From: "kmicklas" <kmicklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvacious: 0.14 -> 0.15
Date: Thu, 21 Oct 2021 22:03:03 +0000
Message-ID: <139795.rc734076153@nixpkgs.nixlore.dev>
In-Reply-To: <139795.rc734061417@nixpkgs.nixlore.dev>
References: <139795@nixpkgs.nixlore.dev> <139795.rc734061417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139795#discussion_r734076153
X-GitHub-Login: kmicklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/mpvacious.nix b/pkgs/applications/video/mpv/scripts/mpvacious.nix
> @@ -1,32 +1,47 @@
> [...]
> +{ lib
> +, stdenvNoCC
> +, fetchFromGitHub
> +, curl
> +, wl-clipboard
> +, xclip
> +, waylandSupport ? true
> +, x11Support ? true

I didn't have it originally (d7cc54e6ccb401ff70aac4d23da627b07a687476) and @zakame suggested it, see above. I don't have a preference one way or another. We can just unconditionally support both.
