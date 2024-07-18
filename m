From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: fix cross compilation for armv7l
Date: Thu, 18 Jul 2024 06:55:31 +0000
Message-ID: <220204.c2235763366@nixpkgs.nixlore.dev>
In-Reply-To: <220204@nixpkgs.nixlore.dev>
References: <220204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220204#issuecomment-2235763366
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Cynerd, I’ve made a few minor adjustments based on this PR and re-implemented buildroot patch in [42fa83e](https://github.com/NixOS/nixpkgs/commit/42fa83e8d79d78df8d603048b604c2a33cca479d) ([0001-nodejs-fix-cross-compilation-for-armv7l.patch](https://github.com/user-attachments/files/16240864/0001-nodejs-fix-cross-compilation-for-armv7l.patch)) so that the emulator trick is upstreamable. What do you think?

I am ok with that. I tried to compile it and ti seems to work so I would go with your solution.
