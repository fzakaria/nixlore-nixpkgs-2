From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update bcachefs, fix build in hydra
Date: Fri, 11 Sep 2020 13:51:11 +0000
Message-ID: <97599.c691107643@nixpkgs.nixlore.dev>
In-Reply-To: <97599@nixpkgs.nixlore.dev>
References: <97599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97599#issuecomment-691107643
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think there is a way yet. Bcachefs is a very unstable thing still and there is not a single release, much less a stable one. The only known compatible versions are whatever is the newest.

We do have a nixos test you can use to do integration tests, I think expanding that to cover most of bcachefs' features would be the best we can do for now. A topic for a different PR though IMO.
