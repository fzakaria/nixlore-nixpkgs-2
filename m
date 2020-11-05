From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] [20.09] Staging next
Date: Thu, 05 Nov 2020 17:23:35 +0000
Message-ID: <102662.c722520701@nixpkgs.nixlore.dev>
In-Reply-To: <102662@nixpkgs.nixlore.dev>
References: <102662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102662#issuecomment-722520701
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh It looks minor, but the breakage has already delayed this iteration of `staging-20.09` while it wasn't even the right solution. See #102946 . A real compatibility problem was masked by disabled tests.
I don't think users for the preceding commits should have to wait this long because we're still fussing around with "one more change".

I guess a `staging`/`staging next` workflow for the releases would be an improvement, but until we decide that, I'd like to have somewhat bounded iterations.
