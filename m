From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_openafs:_1.8.8.1_=E2=86=92_1.8.9pre1?=
Date: Thu, 08 Dec 2022 10:10:30 +0000
Message-ID: <194701.c1342433252@nixpkgs.nixlore.dev>
In-Reply-To: <194701@nixpkgs.nixlore.dev>
References: <194701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194701#issuecomment-1342433252
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, but it seems you aren’t?

My experience has been that OpenAFS prereleases from the stable branch are at least as reliable as the previous final releases. Ubuntu 18.04 LTS and 20.04 LTS both package OpenAFS prereleases to this day. Meanwhile, with Linux 6.1 being released imminently and [expected](https://lore.kernel.org/lkml/Yz%2FZWBeNZvKenEVM@kroah.com/) to become the next LTS kernel, it’s going to be pretty silly to ship an OpenAFS version that doesn’t even support our default kernel.

(I do have to wonder, if your infrastructure is so critical that something with a prerelease label can’t be allowed on it, what it’s doing running `nixos-unstable`…?)
