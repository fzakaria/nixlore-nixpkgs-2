From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.hostname Hydra failure on i686
Date: Sat, 19 Nov 2022 16:15:49 +0000
Message-ID: <201880.c1320916922@nixpkgs.nixlore.dev>
In-Reply-To: <201880@nixpkgs.nixlore.dev>
References: <201880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201880#issuecomment-1320916922
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That sounds like a wrong theory, as you can see the log for `hostname` linked from that page: https://hydra.nixos.org/log/hc1yfxkmb4md7g2sx37697sknw8w2hzv-hostname-1.0.drv
But I confirm that the same build succeeds for me (`pkgsi686Linux.haskellPackages.hostname`, same derivation hash).
