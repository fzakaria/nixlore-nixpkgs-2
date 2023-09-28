From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosenpass: refactor, add module and test
Date: Thu, 28 Sep 2023 13:30:38 +0000
Message-ID: <254813.c1739186753@nixpkgs.nixlore.dev>
In-Reply-To: <254813@nixpkgs.nixlore.dev>
References: <254813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254813#issuecomment-1739186753
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay. Happy to change it back to `lib.platforms.all`, but I don't want to track down `aarch32` as @SuperSandro2000 hinted, and I still want to get this merged. It's a dance between opinions it seems.

Note that upstream gives an indication:
https://github.com/rosenpass/rosenpass/blob/b7a76849b7dee49cadf8aa182e88b4a94fe5f788/flake.nix#L21
