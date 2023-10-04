From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] u-boot: 2023.07.02 -> 2023.10
Date: Wed, 04 Oct 2023 03:08:38 +0000
Message-ID: <258701.c1746061543@nixpkgs.nixlore.dev>
In-Reply-To: <258701@nixpkgs.nixlore.dev>
References: <258701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258701#issuecomment-1746061543
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I quickly built all immediately build-able (with a pkgsCross package set available) u-boot derivations and gathered the results here: https://gist.github.com/jmbaur/466df3f4200914f906c05994d3f38674. All of them that fail also fail on master for the same reason. Luckily the failure is the same, so the fix should be easy. I'm happy to try and track down the SCP binary for these boards and include that in this PR, I'm assuming this means they will need to be marked unfree. I'm also happy keeping them broken and fixing them in a separate PR, just let me know. I also fixed cross-compilation of ubootTools.
