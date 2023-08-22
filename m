From: "ratsclub" <ratsclub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [xmrig] `*** buffer overflow detected ***: terminated` on recent NixOS
Date: Tue, 22 Aug 2023 01:29:43 +0000
Message-ID: <245534.c1687277810@nixpkgs.nixlore.dev>
In-Reply-To: <245534@nixpkgs.nixlore.dev>
References: <245534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245534#issuecomment-1687277810
X-GitHub-Login: ratsclub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry for taking this long to reply. I tried debugging this issue and couldn't find a root cause for now, it's out of my league...

Just to make it clear what I tried:

- running the nixos-unstable `xmrig` on the stable branch
- cherry picking each dependency and pinning them to the stable branch
