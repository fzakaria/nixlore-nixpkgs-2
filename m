From: "poscat0x04" <poscat0x04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fcitx5: autostart with xserver
Date: Sun, 24 Oct 2021 12:15:56 +0000
Message-ID: <125303.c950314307@nixpkgs.nixlore.dev>
In-Reply-To: <125303@nixpkgs.nixlore.dev>
References: <125303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125303#issuecomment-950314307
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, systemd user services won't enjoy the environment variables set by the desktop environment. We should probably revert this as soon as https://github.com/NixOS/nixpkgs/pull/127367 has been merged.
