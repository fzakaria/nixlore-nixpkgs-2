From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/boot/kernel: include nvme kmod by default
Date: Tue, 12 Sep 2023 07:41:27 +0000
Message-ID: <254412.c1715170509@nixpkgs.nixlore.dev>
In-Reply-To: <254412@nixpkgs.nixlore.dev>
References: <254412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254412#issuecomment-1715170509
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've seen it suggested before to re-run `nixos-generate-config` periodically, e.g. when changing hardware and take the hardware-config from that, but I don't think that reflects the reality of how people operate nixos.

It also doesn't help you with the "surprise" breakage when moving from system to system by simply cloning the disk because the old system won't detect the new hardware, yet and the new system won't boot.

I'm fine with the stance of not including exotic hardware, but nvme is the new IDE ... ;)
