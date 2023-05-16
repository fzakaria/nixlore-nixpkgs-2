From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Tue, 16 May 2023 00:01:34 +0000
Message-ID: <119132.c1548773401@nixpkgs.nixlore.dev>
In-Reply-To: <119132@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#issuecomment-1548773401
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can finally provide some news on the development of this PR.

I [managed to resolve the runtime error on Mobilizon 3](https://framagit.org/framasoft/mobilizon/-/issues/1169#note_1977548) and by that solution was also able to rebase the current state of the PR onto latest `nixos-unstable`, while always keeping the test green (which is still my goal with this PR).

Continuing on Mobilizon 3 would be possible now. Although I wonder how many people here are already using this PR already? The change between Mobilizon 2 and 3 turns out to be quite significant in regards to the interface. For that purpose I'll leave this PR at version 2.1.0 for now and bump it to 3.0.4 in a few days. For people that prefer version 2, I pushed the current state to the following branch, although I can't guarantee that I maintain it further, beyond keeping the test green: https://github.com/erictapen/nixpkgs/tree/mobilizon-2
