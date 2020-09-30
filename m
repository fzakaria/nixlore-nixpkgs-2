From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencl-info: fix build
Date: Wed, 30 Sep 2020 17:19:38 +0000
Message-ID: <98054.r499651910@nixpkgs.nixlore.dev>
In-Reply-To: <98054@nixpkgs.nixlore.dev>
References: <98054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98054#pullrequestreview-499651910
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It doesn't seem that anything is going to happen upstream, so let's merge this with the patch. I have added a reference to the PR in the patch comment. If this is unmaintained, we should probably remove it at some point. `clinfo` is better anyway and maintained.

Result of `nixpkgs-review pr 98054` [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- ethminer

  2 packages built:

- ethash
- opencl-info

Thanks @demyanrogozhin for fixing this derivation!

Reviewed-by: danieldk <danieldk@users.noreply.github.com>
