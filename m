From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireless: use udev to wait for interfaces
Date: Wed, 11 Aug 2021 22:46:52 +0000
Message-ID: <127595.c897210278@nixpkgs.nixlore.dev>
In-Reply-To: <127595@nixpkgs.nixlore.dev>
References: <127595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127595#issuecomment-897210278
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed a subtle shell issue with the piping of `udevadm` and `grep`.
I tested everything again and on two machines with different network cards. It should be pretty safe to merge, now.
