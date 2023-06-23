From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs.meta.platforms: restrict to upstream-supported $TARGET_CPUs
Date: Fri, 23 Jun 2023 21:34:27 +0000
Message-ID: <194148.c1605006623@nixpkgs.nixlore.dev>
In-Reply-To: <194148@nixpkgs.nixlore.dev>
References: <194148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194148#issuecomment-1605006623
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amjoseph-nixpkgs Can you provide some more detail on what breaks when building ZFS on platforms other than these five?

I've been running ZFS on `armv7l-linux` (cross-compiled from `x86_64-linux`) for ~6 months now. After this PR landed, I patched my nixpkgs to add `isArmv7` to this list. I can also build a minimal ISO with that patch. I'm hoping we can find a more relaxed check.
