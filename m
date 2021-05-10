From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] megacmd: 1.2.0 -> 1.4.0
Date: Mon, 10 May 2021 18:48:09 +0000
Message-ID: <122405.c837134011@nixpkgs.nixlore.dev>
In-Reply-To: <122405@nixpkgs.nixlore.dev>
References: <122405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122405#issuecomment-837134011
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How much of this (if any) should be a new PR?

Nothing, you can put it all in one commit.

> The latter works for now, but [comments on the AUR](https://aur.archlinux.org/packages/megacmd/) indicate the build will break with ffmpeg 4.4.1.

https://github.com/NixOS/nixpkgs/commit/72354f8ec17b76e70faf2f6b1f1e7ae9a3b9e3c5 is already in staging-next, can you try whether you have the same problem when cherry-picking your commit on staging-next?
