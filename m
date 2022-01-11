From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mpd: use upstream units
Date: Tue, 11 Jan 2022 22:59:35 +0000
Message-ID: <154538.c1010442438@nixpkgs.nixlore.dev>
In-Reply-To: <154538@nixpkgs.nixlore.dev>
References: <154538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154538#issuecomment-1010442438
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about the `systemd.packages` option? I looks to me like it generates files in `/etc/systemd/`: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/system/boot/systemd.nix#L947
