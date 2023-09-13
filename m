From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Wed, 13 Sep 2023 18:01:37 +0000
Message-ID: <216245.c1718083185@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-1718083185
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think the driver's being made during the NixOS rebuild, because when I run `sudo linux-enable-ir-emitter --device /dev/video2 run`; then it says "no driver for /dev/v4l/by-path/pci-0000:00:14.0-usb-0:6:1.2-video-index0 has been configured" instead of when it's in the systemd service it says "no driver for None has been configured"
