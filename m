From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc_filesystem: 1.5.6 -> 1.5.12
Date: Mon, 11 Apr 2022 19:03:21 +0000
Message-ID: <167301.c1095444723@nixpkgs.nixlore.dev>
In-Reply-To: <167301@nixpkgs.nixlore.dev>
References: <167301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167301#issuecomment-1095444723
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would've been nice if the changelog was linked here.

See https://github.com/gulrak/filesystem/releases.

1.5.12 indeed contains the fix (catch2 was failing to build and was vendored).

LGTM.

Result of `nixpkgs-review pr 167301` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built:

- chia
- draco
- ghc_filesystem
- micromamba
- python310Packages.chiapos
- python39Packages.chiapos
