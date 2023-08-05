From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guayadeque: init at 0.4.7
Date: Sat, 05 Aug 2023 21:25:12 +0000
Message-ID: <237007.rc1285124667@nixpkgs.nixlore.dev>
In-Reply-To: <237007@nixpkgs.nixlore.dev>
References: <237007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237007#discussion_r1285124667
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/guayadeque/default.nix b/pkgs/applications/audio/guayadeque/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +, stdenv
> +, fetchFromGitHub
> +, fetchpatch
> +, cmake
> +, pkg-config
> +, wrapGAppsHook
> +, libgpod
> +, wxGTK31

`wxGTK31` is almost orphaned in nixpkgs and may be dropped very soon. Could you patch it for `wxGTK32`?
