From: "jordanisaacs" <jordanisaacs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shairport-sync: 3.3.9 -> 4.1.1
Date: Thu, 12 Jan 2023 03:49:31 +0000
Message-ID: <203869.rc1067673040@nixpkgs.nixlore.dev>
In-Reply-To: <203869.rc1059546632@nixpkgs.nixlore.dev>
References: <203869@nixpkgs.nixlore.dev> <203869.rc1059546632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203869#discussion_r1067673040
X-GitHub-Login: jordanisaacs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/shairport-sync/default.nix b/pkgs/servers/shairport-sync/default.nix
> @@ -1,35 +1,73 @@
> [...]
> +, libuuid
> +, vim
> +, popt
> +, libconfig
> +, libpulseaudio
> +, libjack2
> +, pipewire
> +, soxr

Sorry for the delay, been on vacation. Fixed (forgot to update when I switched from vim.xxd)
