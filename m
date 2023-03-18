From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] RFC: Migrate all Rust packages to `importCargoLock`
Date: Sat, 18 Mar 2023 09:01:07 +0000
Message-ID: <217084.c1474779701@nixpkgs.nixlore.dev>
In-Reply-To: <217084@nixpkgs.nixlore.dev>
References: <217084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217084#issuecomment-1474779701
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should absolutely go for FOD's, however, this is a big size increase.

I think what we need is a store for "lock files". Essentially, we break apart these lock files in tiny chunks so we deduplicate parts. It would be interesting to see how much could actually be gained if done here, just to see if it is worth it at all.
