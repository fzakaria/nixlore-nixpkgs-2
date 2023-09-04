From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dungeondraft: init at 1.1.0.6
Date: Mon, 04 Sep 2023 06:44:14 +0000
Message-ID: <253034.rc1314499145@nixpkgs.nixlore.dev>
In-Reply-To: <253034.rc1314399521@nixpkgs.nixlore.dev>
References: <253034@nixpkgs.nixlore.dev> <253034.rc1314399521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253034#discussion_r1314499145
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/dungeondraft/default.nix b/pkgs/applications/graphics/dungeondraft/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +, dpkg
> +, xorg
> +, libGL
> +, udev
> +, pulseaudio
> +, libkrb5
> +, zlib
> +}:

that has recently been changed

  * #247424
