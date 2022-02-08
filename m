From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] remove unfree HDCP blob from arm-trusted-firmware, closes #148890
Date: Tue, 08 Feb 2022 10:04:04 +0000
Message-ID: <158310.c1032427015@nixpkgs.nixlore.dev>
In-Reply-To: <158310@nixpkgs.nixlore.dev>
References: <158310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158310#issuecomment-1032427015
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Style feedback (even nitpicks) is welcome -- I have quite a number of patches that I'll be submitting over the next few weeks.

I managed to get mips64el to bootstrap (all the way up to building nix out of nixpkgs) and have a bunch of other patches to make the systemd dependency of many packages optional on non-darwin kernels.
