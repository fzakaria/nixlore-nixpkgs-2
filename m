From: "baduhai" <baduhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cemu: init at 2.0-10
Date: Sun, 30 Oct 2022 09:53:24 +0000
Message-ID: <198590.rc1008823692@nixpkgs.nixlore.dev>
In-Reply-To: <198590.rc1008819100@nixpkgs.nixlore.dev>
References: <198590@nixpkgs.nixlore.dev> <198590.rc1008819100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198590#discussion_r1008823692
X-GitHub-Login: baduhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/cemu-wiiu/default.nix b/pkgs/applications/emulators/cemu-wiiu/default.nix
> @@ -0,0 +1,134 @@
> [...]
> +, zstd
> +
> +, vulkan-loader
> +}:
> +
> +let
> +  version = "unstable-2022-10-28";
> +  rev = "e0aaf631c460cd893c3ec682a237891f2d1baa50";

+1 on the tagged releases, especially since the build improvements were implemented and released in a tagged version the raw git repo no longer needs to be used.
