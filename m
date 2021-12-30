From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: 16.2.6 -> 16.2.7
Date: Thu, 30 Dec 2021 04:59:07 +0000
Message-ID: <149766.c1002873647@nixpkgs.nixlore.dev>
In-Reply-To: <149766@nixpkgs.nixlore.dev>
References: <149766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149766#issuecomment-1002873647
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JoshuaFern It does seem to build on Hydra: https://hydra.nixos.org/build/162023614

Your log only prints a warning, which does not look like it stopped the build.

Can you run `nix log /nix/store/bwy3ihns8m4rbdzrn1j66mmv9gflkrx0-ceph-16.2.7.drv` and scroll up to see what the real error is?

Also, what architecture are you on?
