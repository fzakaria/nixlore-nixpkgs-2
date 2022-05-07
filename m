From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: warn users that drmSupport=false argument does nothing
Date: Sat, 07 May 2022 09:45:22 +0000
Message-ID: <171929.c1120177016@nixpkgs.nixlore.dev>
In-Reply-To: <171929@nixpkgs.nixlore.dev>
References: <171929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171929#issuecomment-1120177016
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I'm a bit surprised, as that would mean I misunderstood the config options. I thought that if they offer an `--enable-eme` option, then you could also invert that to `--disable-eme`. But I guess that depends on which config option system the flag is using.

https://github.com/mozilla/gecko-dev/commit/3635c713e761e616321aabf1ddf55f0e0ca41e93
