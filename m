From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rfkill: blocked/unblocked status is not persisted across reboots
Date: Sun, 29 May 2022 19:53:58 +0000
Message-ID: <175347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175347
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

My rough understanding is that systemd-rfkill is meant to persist/restore rfkill state across reboots, however experimental testing across a variety of devices proves this is not the case (unfortunately include a laptop that always comes up with wlan blocked).

I think most users don't notice because, *I think*, network manager maybe does this itself as well?

This is with nixos-unstable but I've observed this anecdotally for years.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/175347
