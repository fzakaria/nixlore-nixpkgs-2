From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add bootstrap tools for aarch64-darwin and add to supportedSystems
Date: Tue, 18 May 2021 20:06:43 +0000
Message-ID: <123557.c843518896@nixpkgs.nixlore.dev>
In-Reply-To: <123557@nixpkgs.nixlore.dev>
References: <123557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123557#issuecomment-843518896
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it is too early to add it to supportedSystems today. I think instead we should have it be its own jobset and potentially its own channel until it has some time to simmer, and get full support in to ofborg.

Agreed. My main concern is if we have "Apple M1 Support" in the release notes, I would just like for that platform to be usable. Higher tier support can come later when other pieces are in place.

But I would like to mention that `x86_64-darwin` was in a limbo state for a long time due to ofborg's lack of build capacity and stagnating contributions for that platform. Also the very real concern about people not having hardware to support a platform (especially for apple, which is expensive, and other issues). 

Also, shoutout to @stephank for doing 100+ darwin fixes for ZHF :partying_face: 

> OK, so for this moment I just pushed the bootstrap hashes to staging-next as [5d22db3](https://github.com/NixOS/nixpkgs/commit/5d22db3c5e811d081efc010be21511ccb8e12e9a) (with typo in commit message) and I modified the staging-next jobset to include aarch64-darwin.

Perfect, I guess that's what I was wanting to hear. Just concerned about this being usable by release time in 10 days. Get those jobs simmering :)
