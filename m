From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Sun, 17 Sep 2023 13:30:09 +0000
Message-ID: <216245.c1722478013@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-1722478013
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The IR package now works (mostly)! I can actually run the configure command, and it goes go through the process of configuring the driver. However when I tell it to save, it says "CRITICAL: Impossible to write driver in etc/linux-enable-ir-emitter/pci-0000:00:14.0-usb-0:6:1.2-video-index0-emitter0.driver: iostream error"
