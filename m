From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild fails on Raspberry Pi 3 B
Date: Fri, 14 Apr 2023 14:14:21 +0000
Message-ID: <167181.c1508616944@nixpkgs.nixlore.dev>
In-Reply-To: <167181@nixpkgs.nixlore.dev>
References: <167181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167181#issuecomment-1508616944
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried to debug this more. Running the same command on a more powerful machine in qemu doesn't yield this error at all but works flawelessly 100% of the times. Sadly that makes reducing this error much harder as a raspberry 3 barely has enough power to bisect nixpkgs.

What memory param did you use for your Qemu machine? maybe try 512m like an RPi02w?

Edit: Another possibility is the speed of swap (disk i/o on sd cards is slow) may play into it.
