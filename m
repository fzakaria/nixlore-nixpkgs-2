From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] u-boot: 2023.07.02 -> 2023.10
Date: Sat, 07 Oct 2023 06:47:37 +0000
Message-ID: <258701.c1751625464@nixpkgs.nixlore.dev>
In-Reply-To: <258701@nixpkgs.nixlore.dev>
References: <258701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258701#issuecomment-1751625464
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a patch to address this, let me know if you think this is appropriate or not. Unfortunately I do not have an rpi to try and reproduce this, but I'll check out the behavior on qemu with bootstd.

Edit: behavior on qemu with two virtio drives looks fine, `bootflow scan -lb` tries the first disk before trying the second, though this really isn't representative of what it seems like is happening on the rpi.
