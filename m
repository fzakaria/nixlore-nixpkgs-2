From: "Kiwi" <Kiwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskellPackages.*: unbreak glirc/matterhorn/QuickCheck/etc
Date: Thu, 26 Nov 2020 03:04:36 +0000
Message-ID: <104770.r538963944@nixpkgs.nixlore.dev>
In-Reply-To: <104770@nixpkgs.nixlore.dev>
References: <104770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104770#pullrequestreview-538963944
X-GitHub-Login: Kiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

edit: this was supposed to show up as being related to this; https://github.com/NixOS/nixpkgs/pull/104770/commits/34ae98d96dd0524ae306f287bfecb348d965687b and it's bs that I can't ask myself to make changes @github

Should these have been in two different commits so that ofborg could build both of them? (it does build them when I name the commit properly, which I think it is, doesn't it? or not because haskell. or maybe not because of multiple commits? it only seems to check one...)

I guess If I had put them in the right order, assuming they do get built, it would still be fine and have to build them both because config-schema depends on config-value so would build it. That was my plan but I had it the other way around and thought config-value depended on config-schema.

Anyway I have built everything on darwin, nixos, and aarch64 nixos. so it should be fine.
