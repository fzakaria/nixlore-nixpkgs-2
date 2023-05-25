From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: introduce `virtualisation.mountHostNixStore` option
Date: Thu, 25 May 2023 17:05:51 +0000
Message-ID: <227881.c1563236403@nixpkgs.nixlore.dev>
In-Reply-To: <227881@nixpkgs.nixlore.dev>
References: <227881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227881#issuecomment-1563236403
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will open a "mass" fix PR for all failed tests due to this PR.

(thankfully, they are exactly the set of PRs which useBootLoader = true; (i.e. no direct boot) + switch to an empty rootfs, so ~10 of them).
