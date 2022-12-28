From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams-for-linux: add libpulseaudio to LD_LIBRARY_PATH
Date: Wed, 28 Dec 2022 14:05:13 +0000
Message-ID: <205790.rc1058370017@nixpkgs.nixlore.dev>
In-Reply-To: <205790.rc1052489816@nixpkgs.nixlore.dev>
References: <205790@nixpkgs.nixlore.dev> <205790.rc1052489816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205790#discussion_r1058370017
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/teams-for-linux/default.nix b/pkgs/applications/networking/instant-messengers/teams-for-linux/default.nix
> @@ -9,6 +9,7 @@
>  , nodejs
>  , fetchYarnDeps
>  , electron
> +, libpulseaudio

It now turns out only `pipewire` is required since electron now has `wayland` in its library path by default. I've updated the suggested changes
