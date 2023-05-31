From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tailscale module doesn't load TUN kernel module
Date: Wed, 31 May 2023 11:25:04 +0000
Message-ID: <235098.c1570009595@nixpkgs.nixlore.dev>
In-Reply-To: <235098@nixpkgs.nixlore.dev>
References: <235098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235098#issuecomment-1570009595
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting @raphaelr. I don't actually explicitly disable that option... so I wonder what's up here. I'm going to see if `tun` is included in my `boot.kernelModules` like it should be, and why it's not loading if not.
