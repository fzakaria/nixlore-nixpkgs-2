From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] leanify: init at unstable-2022-12-04
Date: Sun, 26 Mar 2023 22:28:43 +0000
Message-ID: <223300.c1484243573@nixpkgs.nixlore.dev>
In-Reply-To: <223300@nixpkgs.nixlore.dev>
References: <223300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223300#issuecomment-1484243573
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After seeing the build failure, I explicitly verified compilation on x86_64 and aarch64 linux boxes. They are working fine.

IDK what goes wrong on darwin, I have none to test. So thanks for catching it. For now we have to disable support, I applied your recommended change (this time as separate commit).

As this is a new package, can you mark it for backporting?

Thanks for helping me with my first package, wegank! Logging off for today.
