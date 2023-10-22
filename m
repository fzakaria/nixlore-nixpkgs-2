From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Formally deprecate `boot.loader.raspberryPi`
Date: Sun, 22 Oct 2023 12:15:03 +0000
Message-ID: <241534.c1774078278@nixpkgs.nixlore.dev>
In-Reply-To: <241534@nixpkgs.nixlore.dev>
References: <241534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241534#issuecomment-1774078278
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All is well that ends well: I did not like having to do this migration (and I still think it would've been nice to get better documentation on a migration path as a part of this PR instead of just a "not like this" deprecation warning), but I really appreciate @sorki and @samueldr for their help.

Using #261857 to move to the new bootloader and the overlays in https://gist.github.com/SFrijters/206d2c09656affb04284f076c75a1969 to replace my `dtparams` I have now migrated succesfully while keeping my tweaks intact.
