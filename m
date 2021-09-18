From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lock-kernel-modules: use `udevadm settle`
Date: Sat, 18 Sep 2021 22:41:58 +0000
Message-ID: <138001.c922383865@nixpkgs.nixlore.dev>
In-Reply-To: <138001@nixpkgs.nixlore.dev>
References: <138001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138001#issuecomment-922383865
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I must have messed up the ordering: I tried to combine the dependencies of systemd-udev-settle with this service, but it obviously didn't work right. I'll open a PR to revert this.
