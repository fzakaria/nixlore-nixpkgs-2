From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-resolved: add mdns support option
Date: Wed, 19 Feb 2025 20:46:54 +0000
Message-ID: <211169.c2669723968@nixpkgs.nixlore.dev>
In-Reply-To: <211169@nixpkgs.nixlore.dev>
References: <211169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211169#issuecomment-2669723968
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't had the chance to have another look at mDNS with systemd-resolved. I had switched back to avahi since cups only supports avahi and mDNS service discovery with systemd was underdocumented / broken in that it seemed to only return one entry with seemingly no way to get all.
Feel free to pick up my changes for a new PR, but I don't think I currently have the capacity to push this myself, sorry.
