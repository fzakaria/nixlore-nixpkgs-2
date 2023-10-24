From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vpp: init at 23.06
Date: Tue, 24 Oct 2023 21:59:27 +0000
Message-ID: <256601.c1778109771@nixpkgs.nixlore.dev>
In-Reply-To: <256601@nixpkgs.nixlore.dev>
References: <256601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256601#issuecomment-1778109771
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, impressive!

I packaged VPP for myself a long while ago for some projects but didn't bother upstreaming it (sorry).
While presumably far from generic, you can take a look and check if there is anything you might want to implement here (perhaps the buffer/hugepages math and vpp_papi packaging):

https://github.com/vifino/nix-geht/blob/master/pkgs/vpp/default.nix
https://github.com/vifino/nix-geht/blob/master/modules/vpp/default.nix

I didn't map all options but only added options for what made sense to me and instead chose to a dumb `extraConfig`, which is clearly different than what you are doing here.

When (or if) this gets merged, I'll switch to the derivation at least.
I also volunteer as co-maintainer.
