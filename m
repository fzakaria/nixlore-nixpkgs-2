From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-resolved: add mdns support option
Date: Sun, 29 Jan 2023 18:16:28 +0000
Message-ID: <211169.c1407733390@nixpkgs.nixlore.dev>
In-Reply-To: <211169@nixpkgs.nixlore.dev>
References: <211169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211169#issuecomment-1407733390
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avahi and the systemd-resolved mDNS resolver should probably not both be enabled at the same time. Should I add a `mkIf mdnsEnable (mkDefault false)` (if that is even possible this way) for `services.avahi.enable`, or should I just add an assertion preventing both being on at the same time?
