From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Glimpse fails to launch: "GEGL operation missing"
Date: Tue, 03 Aug 2021 11:11:00 +0000
Message-ID: <132405.c891757658@nixpkgs.nixlore.dev>
In-Reply-To: <132405@nixpkgs.nixlore.dev>
References: <132405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132405#issuecomment-891757658
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report, @sersorrel. Unfortunately I cannot reproduce your issue. Neither on 11c662074e2ae3dddd7e157918b6981de4ce7857 as you reported nor on current `nixos-unstable`.

Could you elaborate on your setup a bit? Which window manager/desktop environment are you using? Is it possible that you modified glimpse in an overlay?

I'm running Sway (Wayland) and deleted `~/.config/Glimpse` and `~/.cache/glimpse` before testing to make sure I didn't have any leftover state in my home directory.
