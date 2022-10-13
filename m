From: "HunterThueson" <HunterThueson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia-X11 build fails on 22.05 with kernel 6.0
Date: Thu, 13 Oct 2022 18:49:55 +0000
Message-ID: <195654.c1278039695@nixpkgs.nixlore.dev>
In-Reply-To: <195654@nixpkgs.nixlore.dev>
References: <195654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195654#issuecomment-1278039695
X-GitHub-Login: HunterThueson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that this is happening to me as well, same steps to reproduce as listed above. In case it helps, here's the output I get when I run `nix-store --read-log /nix/store/l40pbjvjyznhq5izaq801799qynnj2gq-nvidia-x11-515.48.07-6.0.drv` on the same derivation that fails to build for @ThoFrank (the one that fails for me as well):

https://gist.github.com/HunterThueson/f932910081b6e6b8e6e4ae9b9610372c
