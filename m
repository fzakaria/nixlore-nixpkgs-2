From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/{sudo,-rs}: revert sudo-rs, make own module
Date: Thu, 21 Sep 2023 13:19:17 +0000
Message-ID: <256491.r1637815569@nixpkgs.nixlore.dev>
In-Reply-To: <256491@nixpkgs.nixlore.dev>
References: <256491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256491#pullrequestreview-1637815569
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think this direction is a lot more productive than the "quick! merge it before it bitrots" approach that we saw in https://github.com/NixOS/nixpkgs/pull/253876, good.

However, I'm wondering what happened to the manual changes: Comparing https://github.com/NixOS/nixpkgs/pull/256472/files#diff-3aa4af7420bc171f80cd8160cba96b688adbb702eb283f20e86cc4d2d81df42a with this, it looks like this PR may still have the (now wrong) updates to the nixos manual. But it's hard to tell because we're mixing revert and replacement here.

So I'm wondering if it wouldn't make more sense to rebase this on https://github.com/NixOS/nixpkgs/pull/256472, if only to get a cleaner diff for review. But at the very least, this PR should probably also update the nixos manual.
