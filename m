From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkShellMinimal: Create an ultra minimal nix-shell
Date: Wed, 04 Aug 2021 17:05:31 +0000
Message-ID: <132617.c892824002@nixpkgs.nixlore.dev>
In-Reply-To: <132617@nixpkgs.nixlore.dev>
References: <132617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132617#issuecomment-892824002
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The user should choose their own bash implementation if they don't want to use the impure PATH's bash, so optimizing it is another topic.

Did you mean to use `/bin/sh` in the builder? That's not so bad, because that's not used for the actual shell and the builder logic is, well, super simple.
