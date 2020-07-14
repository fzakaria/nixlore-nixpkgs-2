From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/networkd: update options
Date: Tue, 14 Jul 2020 17:22:13 +0000
Message-ID: <91960.r448311053@nixpkgs.nixlore.dev>
In-Reply-To: <91960@nixpkgs.nixlore.dev>
References: <91960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91960#pullrequestreview-448311053
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I tried reviewing this, but it's really hard to do.

e9d13d37515cde47ec24410ca19866e68e5a7bd5 added some commented-out checks due to Nix' <= 2.2 integer size, and 70407f09da97a4a4a79d1927c7074ca317f37d7f commented them back in. Could this be squashed together, so we only add the checks in a single commit?

Also, e9d13d37515cde47ec24410ca19866e68e5a7bd5 does a bit too much at once. For example, it removes `OriginalName`. Is this intended?

Could you revise the commits, and make it these changes easier to review? Maybe something like this also deserves a separate commit.

Thanks again for your patience! I'll try to react quicker on further updates.
