From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] meilisearch: 0.9.0 -> 0.21.1
Date: Fri, 03 Sep 2021 01:46:46 +0000
Message-ID: <136353.c912188337@nixpkgs.nixlore.dev>
In-Reply-To: <136353@nixpkgs.nixlore.dev>
References: <136353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136353#issuecomment-912188337
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kolloch changing the buildRustCrate itself is a good idea, I was on the fence, since it's not all the crates that need this, but a lot of them.

Regarding the naming, you're right, wrapping it in another derivation should be an easy solution.

Thanks a lot for having taken a look at this!
