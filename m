From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dataexplorer: 3.7.3 -> 3.7.4
Date: Mon, 02 Jan 2023 13:01:33 +0000
Message-ID: <208523.r1233755833@nixpkgs.nixlore.dev>
In-Reply-To: <208523@nixpkgs.nixlore.dev>
References: <208523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208523#pullrequestreview-1233755833
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

With #208646 merged, this PR works fine.

Result of `nixpkgs-review pr 208523` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- dataexplorer

`result/bin/DataExplorer` runs fine, tested with a battery charger.

There is still backport PR #206326 for the previous update, which probably needs to be merged before this PR can be backported.

Reviewed-by: panicgh <panicgh@users.noreply.github.com>
