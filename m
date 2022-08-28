From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klipper: additional config options
Date: Sun, 28 Aug 2022 07:07:35 +0000
Message-ID: <188273.c1229395479@nixpkgs.nixlore.dev>
In-Reply-To: <188273@nixpkgs.nixlore.dev>
References: <188273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188273#issuecomment-1229395479
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I think I got it this time ;D

I removed release notes, since now nothing breaking is happening or is version gated — all of the new behavior is gated by `isConfigMutable`. You can also now specify `configFile`, which is mutually exclusive with `settings`. Either is used for /etc/klipper.cfg if config is not mutable, and as a default value for `mutableConfigPath` otherwise.

It looks like it generates proper systemd files, although I do need some double-checking.

@lovesegfault pleeeease? <3
