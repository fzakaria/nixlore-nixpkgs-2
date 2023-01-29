From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-resolved: add mdns support option
Date: Sun, 29 Jan 2023 18:01:28 +0000
Message-ID: <211169.c1407730032@nixpkgs.nixlore.dev>
In-Reply-To: <211169@nixpkgs.nixlore.dev>
References: <211169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211169#issuecomment-1407730032
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've pushed a change to support opening the firewall for both mdns and llmnr. I'm not sure if the way I wrote those options is idiomatic and would appreciate if someone were to look over them in that regard (still pretty new to the nix language).
Ideally this change should be backwards compatible with existing configurations.

_Edit: avahi already had a similar `openFirewall` option for mDNS, but I found nothing for LLMNR_
