From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_treewide:_sha512_=E2=86=92_hash?=
Date: Sat, 16 Sep 2023 19:45:40 +0000
Message-ID: <255512.c1722302290@nixpkgs.nixlore.dev>
In-Reply-To: <255512@nixpkgs.nixlore.dev>
References: <255512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255512#issuecomment-1722302290
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> From what you say I'd think it would be better to document them.

Presumably, they were previously documented and were eventually removed.  IDK which PR removed it, and for what reason, so I'm certainly not going to blindly revert that.

> Even if they would be considered deprecated for new packages or something, in which case you just express that in those docs (though I'm not aware of such a decision so far).

IDK how normative that is, but Eelco Dolstra was already [stating in 2020](https://github.com/NixOS/nix/issues/4354#issuecomment-744358748) that “nowadays it's better to use SRI hashes, which is what the new CLI defaults to.”

In general, I agree it makes sense to have a hash format that is preferred and tooling defaults to; especially if that format is an actual standard, so we interop with other software.
