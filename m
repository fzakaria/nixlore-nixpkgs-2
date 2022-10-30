From: "baduhai" <baduhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cemu: init at 2.0-10
Date: Sun, 30 Oct 2022 09:55:02 +0000
Message-ID: <198590.rc1008823984@nixpkgs.nixlore.dev>
In-Reply-To: <198590.rc1008818348@nixpkgs.nixlore.dev>
References: <198590@nixpkgs.nixlore.dev> <198590.rc1008818348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198590#discussion_r1008823984
X-GitHub-Login: baduhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/cemu-wiiu/default.nix b/pkgs/applications/emulators/cemu-wiiu/default.nix
> @@ -0,0 +1,134 @@
> [...]
> +
> +let
> +  version = "unstable-2022-10-28";
> +  rev = "e0aaf631c460cd893c3ec682a237891f2d1baa50";
> +  hash = "sha256-GJA/lJJqShuHeYirBW1kyVsU44kMpmAn916PSGOnKkY=";
> +
> +  # TODO: Maybe put into a separate package? This is written by a Cemu
> +  # developer and not really used outside Cemu.

That would indeed be useful to have exposed, I didn't know what it was used for apart from it being a dependency for cemu, so I didn't see a necessity for it to be its own package.
