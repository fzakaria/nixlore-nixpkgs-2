From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cutter: 1.12.0 -> 2.0.0
Date: Wed, 31 Mar 2021 22:55:23 +0000
Message-ID: <118041.rc605271168@nixpkgs.nixlore.dev>
In-Reply-To: <118041.patch.ca9ca6eec9df@nixpkgs.nixlore.dev>
References: <118041@nixpkgs.nixlore.dev> <118041.patch.ca9ca6eec9df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118041#discussion_r605271168
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/rizin/cutter.nix b/pkgs/development/tools/analysis/rizin/cutter.nix
> @@ -0,0 +1,47 @@
> [...]
> +, qmake, pkg-config
> +# Qt
> +, qtbase, qtsvg, qtwebengine, qttools
> +# buildInputs
> +, rizin
> +, python3
> +, wrapQtAppsHook
> +, cmake

Those seem to be `nativeBuildInputs` as well.
