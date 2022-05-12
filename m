From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xpra: 4.3.2 -> 4.3.3
Date: Thu, 12 May 2022 11:08:09 +0000
Message-ID: <172682.rc871250822@nixpkgs.nixlore.dev>
In-Reply-To: <172682.patch.ca0775ae1a96@nixpkgs.nixlore.dev>
References: <172682@nixpkgs.nixlore.dev> <172682.patch.ca0775ae1a96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172682#discussion_r871250822
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xpra/default.nix b/pkgs/tools/X11/xpra/default.nix
> @@ -56,41 +83,81 @@ in buildPythonApplication rec {
>        inherit libfakeXinerama;
>      })
>      ./fix-41106.patch  # https://github.com/NixOS/nixpkgs/issues/41106
> +    ./fix-122159.patch # https://github.com/NixOS/nixpkgs/issues/122159

You didn't commit this file and can we fetchpatch the change?
