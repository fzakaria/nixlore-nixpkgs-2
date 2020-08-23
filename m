From: "golddranks" <golddranks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Rewrite raspberrypi-builder.sh based on extlinux
Date: Sun, 23 Aug 2020 13:22:19 +0000
Message-ID: <91295.c678773998@nixpkgs.nixlore.dev>
In-Reply-To: <91295@nixpkgs.nixlore.dev>
References: <91295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91295#issuecomment-678773998
X-GitHub-Login: golddranks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After using NixOS with this patch for a while, I noticed a problem when updating my system: the shellcheck dependency requires transitively the library Trifecta 2.1 that fails some tests on Raspberry Pi 4 and doesn't build. (The dependency chain: shellcheck-0.7.1→pandoc-2.9.2.1→haddock-library-1.8.0→tree-diff-0.1->trifecta-2.1) I wonder if other people are having this problem?
