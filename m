From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hnix-store-core: unbreak build on darwin
Date: Sat, 13 Mar 2021 22:20:46 +0000
Message-ID: <115928.c798794576@nixpkgs.nixlore.dev>
In-Reply-To: <115928@nixpkgs.nixlore.dev>
References: <115928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115928#issuecomment-798794576
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I'm the gay that loves merging contributed stuff anyway. It makes contributors happy, which is a good thing.

This PR solves the things until the next Hackage update, and when the other patch is merged, I can rebase mine if something.

---

@marsam.

Maintenance situation in `Store-*` started to move and resolve just recently.
Lets say that `Store-*` projects received the CI only very recently and the maintenance clog was big and cleans-up very slowly bit-by-bit. There is was a cascade of maintenance tasks to solve, and some from that cascade are still left.

Our `Store-Remote` is broken for darwin, currently, we not going to fix it for an unknown period of time, since I do not know the `Store-Remote` project and the change requires pretty deep changes, what that `linux-headers` use is about, and we have too few hands and no one uses darwin and we do not know how it operates, Since `Remote` broken for darwin, as things work currently - that also breaks the HNix executable for darwin, the executable is available only on new GHCs > 8.10.

We are a couple of people, and I am concentrated more on transformations of the projects than on support, currently.

If something, it would stabilize as time goes on.
