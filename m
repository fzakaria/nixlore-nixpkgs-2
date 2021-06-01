From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Evolution, epiphany: Webkitgtk bubblewrapper crashes when LD_LIBRARY path points into /run/current-system/** (the case on a pipewire system with jack emulation)
Date: Tue, 01 Jun 2021 12:47:58 +0000
Message-ID: <110468.c852096418@nixpkgs.nixlore.dev>
In-Reply-To: <110468@nixpkgs.nixlore.dev>
References: <110468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110468#issuecomment-852096418
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just updated from nixos-20.09 to nixos-21.05 with `services.pipewire.jack.enable = true` and get the same error.
