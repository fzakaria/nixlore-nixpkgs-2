From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cemu: init at 2.0-10
Date: Sun, 30 Oct 2022 09:19:38 +0000
Message-ID: <198590.rc1008819100@nixpkgs.nixlore.dev>
In-Reply-To: <198590@nixpkgs.nixlore.dev>
References: <198590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198590#discussion_r1008819100
X-GitHub-Login: misuzu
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

Maybe we should use tagged release instead? https://github.com/cemu-project/Cemu/releases/tag/v2.0-10
