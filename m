From: "neowsl" <neowsl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun-baseline: init at 0.7.0
Date: Thu, 27 Jul 2023 06:22:52 +0000
Message-ID: <203379.c1652981765@nixpkgs.nixlore.dev>
In-Reply-To: <203379@nixpkgs.nixlore.dev>
References: <203379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203379#issuecomment-1652981765
X-GitHub-Login: neowsl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Having two distinct derivations seems a bit overkill to me, when in reality it's (more or less) a matter of building bun with zig normally, or with the CPU model specified as baseline. To be clear, I have not looked into the bun-baseline project to see if there are any additional patches applied to it, but given that the bun upstream codebase already has checks for this baseline compilation, I would expect not.

That sounds like a great idea! I initially wanted to modify the existing bun derivation, but I didn't know how to check the CPU model during compilation. If someone is more experienced with Nix, I think that approach would be better.
