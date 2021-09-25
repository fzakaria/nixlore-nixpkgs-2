From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon: Session Crash when i try to take a screenshot
Date: Sat, 25 Sep 2021 11:02:06 +0000
Message-ID: <139404.c927104699@nixpkgs.nixlore.dev>
In-Reply-To: <139404@nixpkgs.nixlore.dev>
References: <139404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139404#issuecomment-927104699
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is introduced in [elementary/gala: Add initial support for Mutter 40](https://github.com/elementary/gala/pull/980) (though we are using Mutter 3.38).

I will try to patch gala if possible, ~~or revert gala to a legacy version when I failed to do so~~.

---

Can confirm that the issue can be reproduced and by reverting the [elementary/gala: Add initial support for Mutter 40](https://github.com/elementary/gala/pull/980) change the issue can be fixed. I will submit a PR in 48 hours.
