From: "Thatoo" <Thatoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: COSMIC Desktop Environment
Date: Mon, 09 Jun 2025 16:50:54 +0000
Message-ID: <259641.c2956348578@nixpkgs.nixlore.dev>
In-Reply-To: <259641@nixpkgs.nixlore.dev>
References: <259641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259641#issuecomment-2956348578
X-GitHub-Login: Thatoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The notification center applet doesn't display/work so far.

After last time I did (yesterday)
```
sudo nix flake update
sudo nixos-rebuild switch --show-trace --flake .#Desktop
```
, the notification center applet has appeared.
