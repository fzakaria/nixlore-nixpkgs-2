From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: discord: Discord with OpenASAR fails to show title bar
Date: Sun, 11 Jun 2023 15:18:16 +0000
Message-ID: <237129.c1586211556@nixpkgs.nixlore.dev>
In-Reply-To: <237129@nixpkgs.nixlore.dev>
References: <237129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237129#issuecomment-1586211556
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's caused by your environment variables https://github.com/Ringlings/nixos/blob/master/patches/wayland.nix
and looks like OA makes one of these work.

Discord's electron setup simply isn't ready for wayland yet, or should I say they don't care at all :)
