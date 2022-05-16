From: "miallo" <miallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos:nixos-rebuild: allow switching to a specific generation number
Date: Mon, 16 May 2022 09:24:36 +0000
Message-ID: <105910.c1127437067@nixpkgs.nixlore.dev>
In-Reply-To: <105910@nixpkgs.nixlore.dev>
References: <105910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105910#issuecomment-1127437067
X-GitHub-Login: miallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not sure if we use [[ or [ in the file. I think so far we are mixing.

Correct, e.g.: https://github.com/NixOS/nixpkgs/blob/2516caecaea15912cc7991e06e343f0b3045224a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh#L163-L166
I am fine to switch it in any direction. Should I go for `[[` in this PR, because it is in there any ways?

> Can you please run shellcheck and fix all reasonable complaints in the code you changed? I think there are some left.

I think (now) there is nothing from this PR left. A few `SSHOPTS`, one `mkdir` from 2013 and something related to `nixos-rebuild edit`

> send to nixos-dev channel to get more people to review it
> Just the few nitpicks above.

Thanks a lot for the review already! I definitely can learn a lot more about shell scripting, so every comment is highly valued!
