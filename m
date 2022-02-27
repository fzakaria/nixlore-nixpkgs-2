From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unpack-bootstrap-tools.sh: use patchelf to undo nuke-refs and nothing else
Date: Sun, 27 Feb 2022 01:04:01 +0000
Message-ID: <161925.c1052885334@nixpkgs.nixlore.dev>
In-Reply-To: <161925@nixpkgs.nixlore.dev>
References: <161925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161925#issuecomment-1052885334
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both the CI checks as well as my own builds on {arm64, amd64, mips64} have made it to well past the point where they're linking to or using binaries from /nix/store/*-bootstrap-tools/, so I'm marking this PR as ready for review.

The CI checks may false-fail due to the sheer amount of stuff being rebuilt leading to a timeout.  That happened for my patchelf submission.
