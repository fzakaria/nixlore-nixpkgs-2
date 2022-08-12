From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.05] gamescope: init at 3.11.33-jupiter-3.3-2
Date: Fri, 12 Aug 2022 23:14:21 +0000
Message-ID: <186347.rc944931387@nixpkgs.nixlore.dev>
In-Reply-To: <186347.rc944913821@nixpkgs.nixlore.dev>
References: <186347@nixpkgs.nixlore.dev> <186347.rc944913821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186347#discussion_r944931387
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/gamescope/default.nix b/pkgs/applications/window-managers/gamescope/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +, libxkbcommon
> +, libcap
> +, SDL2
> +, pipewire
> +, udev
> +, pixman
> +, libinput
> +, libseat

Oh I see, hm, so another commit should be done addressing this right? I'm not so sure where to look for the original names the alias refer to. However, whenever that happens the backport will have to be done manually right?
