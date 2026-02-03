From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium: installed app won't launch
Date: Tue, 03 Feb 2026 18:09:40 +0000
Message-ID: <150826.c3842858938@nixpkgs.nixlore.dev>
In-Reply-To: <150826@nixpkgs.nixlore.dev>
References: <150826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150826#issuecomment-3842858938
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are unable to reproduce this on Sway and KDE Plasma. The `.desktop` files in `~/.local/share/applications` have `Exec=chromium` and not some absolute `Exec=/nix/store/...` to the unwrapped binary.

Edit: This is actually a duplicate of #138572 and as such has been fixed by #206401.
