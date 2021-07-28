From: "VergeDX" <VergeDX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtscrcpy: init at 1.7.0
Date: Wed, 28 Jul 2021 14:14:26 +0000
Message-ID: <131674.rc678342875@nixpkgs.nixlore.dev>
In-Reply-To: <131674.rc678052005@nixpkgs.nixlore.dev>
References: <131674@nixpkgs.nixlore.dev> <131674.rc678052005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131674#discussion_r678342875
X-GitHub-Login: VergeDX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/qtscrcpy/default.nix b/pkgs/misc/qtscrcpy/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +, fetchFromGitHub
> +, cmake
> +, libsForQt5
> +, copyDesktopItems
> +, android-tools
> +, makeDesktopItem
> +, lib
> +}:

Giving an FFmpeg fixes the build on aarch64, good!
