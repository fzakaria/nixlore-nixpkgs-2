From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] honggfuzz: 2.2 -> 2.3.1
Date: Thu, 03 Sep 2020 21:49:39 +0000
Message-ID: <94506.c686781786@nixpkgs.nixlore.dev>
In-Reply-To: <94506@nixpkgs.nixlore.dev>
References: <94506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94506#issuecomment-686781786
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased, added a `postPatch` to fix the `clang` path in the `hfuzz-cc.c` source.
