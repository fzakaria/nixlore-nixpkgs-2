From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc: add aarch64-darwin and x86_64-darwin to platforms
Date: Wed, 04 Jan 2023 21:47:02 +0000
Message-ID: <209086.rc1061910408@nixpkgs.nixlore.dev>
In-Reply-To: <209086.patch.2410b9204b49@nixpkgs.nixlore.dev>
References: <209086@nixpkgs.nixlore.dev> <209086.patch.2410b9204b49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209086#discussion_r1061910408
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/vlc/linux.nix b/pkgs/applications/video/vlc/linux.nix
> @@ -0,0 +1,234 @@
> [...]
> +, qtwayland
> +, qtx11extras
> +, wrapQtAppsHook
> +, version
> +, src
> +, meta
> +, lib
> +, stdenv

This has been declared at the top of the file.
