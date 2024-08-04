From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Create boot.loader.systemd-boot.rebootForBitlocker option
Date: Sun, 04 Aug 2024 20:09:40 +0000
Message-ID: <253260.c2267654873@nixpkgs.nixlore.dev>
In-Reply-To: <253260@nixpkgs.nixlore.dev>
References: <253260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253260#issuecomment-2267654873
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, having said all that, `systemd` on NixOS 24.05 is on 255, and according to the man page for `loader.conf`, the Bitlocker option was introduced in version 251. So, perhaps we just need to enable a compile-time option. However, again, the question is - do we backport to 24.05?

And if so, will we put a strain on Hydra and other caches?
