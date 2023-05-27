From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cage: fix segfault when called with -m last
Date: Sat, 27 May 2023 10:35:08 +0000
Message-ID: <232917.r1447309158@nixpkgs.nixlore.dev>
In-Reply-To: <232917@nixpkgs.nixlore.dev>
References: <232917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232917#pullrequestreview-1447309158
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Sorry for my very late review @peterhoeg.

The change should be fine (I'm not too keen on `-O0` but it's definitely much better than segfaulting - not sure if any other distributions use this workaround though).

> I do apologize for the noise introduced by the auto formatter. The only real change is the CFLAGS bit.

Could you please put the formatting changes into a dedicated commit? I'm really not a fan of having such changes as noise in a commit that fixes a segfault.

It might also be a good idea to upvote/confirm the upstream issue and solution.
