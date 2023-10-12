From: "jshcmpbll" <jshcmpbll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] beeper: 3.71.16 -> 3.80.17
Date: Thu, 12 Oct 2023 03:51:34 +0000
Message-ID: <259636.c1758869848@nixpkgs.nixlore.dev>
In-Reply-To: <259636@nixpkgs.nixlore.dev>
References: <259636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259636#issuecomment-1758869848
X-GitHub-Login: jshcmpbll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, yes, sorry haha. Would love to have you!

Honestly probably not needed, `qt5.callPackage`. There was a lot of back and forth and I am not sure if I contributed that dependency or of someone else did but we can certainly give it a go without it. Ill do some testing.

I have good news for you! Yes, beeper was crashing constantly for me and I even reached out to support but I found the following reddit post the other day that fixed it for me! - https://www.reddit.com/r/beeper/comments/16p6oxl/comment/k1r79ci/?utm_source=share&utm_medium=web2x&context=3

I dont know if I should open an issue in nixpkgs or just add a comment to the derivation but I think a lot of people using beeper on nix are probably having the same problem. (not that it is specific to nix as the reddit user is saying they are on ~~ubuntu~~ arch)
