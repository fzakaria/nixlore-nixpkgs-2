From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox-bin: cleanup, use autoPatchelfHook
Date: Thu, 21 Sep 2023 17:17:15 +0000
Message-ID: <256292.rc1333383195@nixpkgs.nixlore.dev>
In-Reply-To: <256292.patch.40483b3bb58e@nixpkgs.nixlore.dev>
References: <256292@nixpkgs.nixlore.dev> <256292.patch.40483b3bb58e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256292#discussion_r1333383195
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox-bin/default.nix b/pkgs/applications/networking/browsers/firefox-bin/default.nix
> @@ -1,44 +1,12 @@
> [...]
> -, nss
> -, pango
> -, pipewire
> +, libva
>  , pciutils
> -, heimdal
> -, libpulseaudio
> -, systemd

why have these been removed?
