From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam fails to launch on unstable
Date: Sun, 09 Jul 2023 23:06:22 +0000
Message-ID: <238101.c1627855255@nixpkgs.nixlore.dev>
In-Reply-To: <238101@nixpkgs.nixlore.dev>
References: <238101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238101#issuecomment-1627855255
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you are running an Nvidia graphics card, you can try one of the following workarounds.

- Delete Nvidia Cache `~/.cache/nvidia/GLCache`.
- Use Steam Beta as it has a workaround applied for Nvidia.
- Temporarily disabling `GPU-accelerated web rendering` inside of Steam while using `-vgui` until next steam update.
