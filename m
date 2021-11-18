From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rhash: 1.4.1 -> 1.4.2
Date: Thu, 18 Nov 2021 07:57:12 +0000
Message-ID: <136282.c972621483@nixpkgs.nixlore.dev>
In-Reply-To: <136282@nixpkgs.nixlore.dev>
References: <136282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136282#issuecomment-972621483
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't build on x86_64-darwin, breaking veery many packages transitively.  Log: https://hydra.nixos.org/log/kwqzl1axr1f08v91ld9344xa3jbdpbx3-rhash-1.4.2.drv
It's in `staging-next` branch now #146259, potentially delaying the 21.11 stabilization.
