From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] platforms.nix: use {} on failed detection instead of silently assuming pc
Date: Wed, 09 Mar 2022 02:27:02 +0000
Message-ID: <161156.c1062491499@nixpkgs.nixlore.dev>
In-Reply-To: <161156@nixpkgs.nixlore.dev>
References: <161156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161156#issuecomment-1062491499
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually on second thought we could also return an `{}`

Okay, after looking more carefully, yes, that is a better idea.

I pushed a patch implementing this, as well as an additional patch with some comments explaining what (I think) `platforms.nix` is all about, and why an empty attrset is okay here.  If the comment-commit is incorrect you can just drop it before merging.
