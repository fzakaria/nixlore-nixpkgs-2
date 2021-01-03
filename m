From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark-*: pass in overridden libpcap in all-packages.nix
Date: Sun, 03 Jan 2021 15:16:45 +0000
Message-ID: <96950.c753632355@nixpkgs.nixlore.dev>
In-Reply-To: <96950@nixpkgs.nixlore.dev>
References: <96950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96950#issuecomment-753632355
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit message is still the old one (and we don't disable bluetooth anymore). Maybe

> wireshark-*: pass in overridden libpcap in all-packages.nix
>
> This allows building wireshark-* with a explicitly disabled bluezSupport in an overlay.
