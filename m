From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xsnow: 3.3.0 -> 3.3.1
Date: Sun, 05 Sep 2021 03:32:10 +0000
Message-ID: <136739.r746609742@nixpkgs.nixlore.dev>
In-Reply-To: <136739@nixpkgs.nixlore.dev>
References: <136739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136739#pullrequestreview-746609742
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

After checking the CI, we probably need this to be tested on x86_64-darwin.

However, the failure has been there since https://github.com/NixOS/nixpkgs/runs/2769835748, I am not sure.

---

- https://sourceforge.net/p/xsnow/code/419/
- https://sourceforge.net/p/xsnow/code/419/tree//trunk/xsnow/ChangeLog

> version 3.3.1
> - 1:fix issues with LXDE desktop and xscreensaver

While I was not able to test this with LXDE (I think there is no related NixOS options currently), it builds and works (snows) on my Pantheon desktop, so looks good to me.

https://user-images.githubusercontent.com/20080233/132114421-109ed5cc-63c5-4b1f-9a42-4b2f8ebafa18.png

Reviewed-by: bobby285271 <bobby285271@users.noreply.github.com>
