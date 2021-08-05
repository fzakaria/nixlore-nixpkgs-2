From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpp-utilities: 5.10.5 -> 5.11.0
Date: Thu, 05 Aug 2021 17:44:30 +0000
Message-ID: <132615.c893658992@nixpkgs.nixlore.dev>
In-Reply-To: <132615@nixpkgs.nixlore.dev>
References: <132615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132615#issuecomment-893658992
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that it is only required to rebuild qtutilities/syncthingtray/tagparser/tageditor if the soname changes (which happens only on a major version bump).

Nix is rebuilding reverse dependencies by default for all such version bumps, even if soname doesn't change, and even if something esoteric such as a script building the package is slightly changing but doesn't change the final output. That's how nix is working, and it's a price we are willing to pay for purity.

Thanks for the consideration though.
