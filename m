From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arm-trusted-firmware: tell Makefile how our C compilers are named
Date: Sun, 20 Aug 2023 09:15:45 +0000
Message-ID: <247922.c1685233844@nixpkgs.nixlore.dev>
In-Reply-To: <247922@nixpkgs.nixlore.dev>
References: <247922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247922#issuecomment-1685233844
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see a reason why it shouldn't be possible. It's just more finnicky since the bintools wrapper needs to be passed to the cc wrapper.
