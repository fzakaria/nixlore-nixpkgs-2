From: "pimeys" <pimeys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prisma: #135934 follow-up corrections
Date: Sat, 25 Sep 2021 11:23:25 +0000
Message-ID: <139298.c927107027@nixpkgs.nixlore.dev>
In-Reply-To: <139298@nixpkgs.nixlore.dev>
References: <139298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139298#issuecomment-927107027
X-GitHub-Login: pimeys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, just running the generator is not that much fun. I went running for one hour and came back to see it still running.

So, if somebody now accidentally updates all packages, the prisma version might be different than engines, leading to a system with undefined behavior. It should not be super broken, but definitely not very nice...

I'm doing soon another PR to 3.1.1 version and fixing the patching system in the engines, but after that I'd like to find a good way to have the prisma and prisma-engines packages in the system, that is easy to update together when a new version gets out, and not having an accidental update of only the js library...
