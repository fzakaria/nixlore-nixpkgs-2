From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: re-add isMachO helper function
Date: Sat, 18 Sep 2021 00:58:34 +0000
Message-ID: <138334.c922150961@nixpkgs.nixlore.dev>
In-Reply-To: <138334@nixpkgs.nixlore.dev>
References: <138334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138334#issuecomment-922150961
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Although, ideally this bug should be fixed in Nix. `get-env.sh` just needs to escape characters outside of the `0x20..0x7F` byte range with `\u`: [NixOS/nix#5262 (comment)](https://github.com/NixOS/nix/issues/5262#issuecomment-922145950).

I agree. However, I think that having a working version of this function is better than not, while Nix is getting fixed. (see https://github.com/NixOS/nixpkgs/pull/133808#issuecomment-922020502)

I'll defer to others to see if we want to merge this or not.
