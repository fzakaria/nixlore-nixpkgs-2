From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heketi: init at 10.4.1
Date: Fri, 16 Sep 2022 19:04:54 +0000
Message-ID: <191188.c1249709426@nixpkgs.nixlore.dev>
In-Reply-To: <191188@nixpkgs.nixlore.dev>
References: <191188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191188#issuecomment-1249709426
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for explaining your motivation.

> So although the project may get "archived soon", it is neither deprecated nor obsolete

According to one of the maintainers it is: https://github.com/heketi/heketi/pull/1904#issuecomment-1197100513

I understand that end-of-maintenance doesn't mean the software stops working, but it does mean there won't be any support in case it starts to fail. My main concern is for what should be done when the project gets archived?

I can't judge whether the remaining user base is large enough to justify the cost of adding it to the tree, but maybe adding it to the [NUR](https://nur.nix-community.org/) would be a safe and hopefully acceptable compromise?

Don't get me wrong, I do appreciate your intent. But as reviewer time is a rare good in nixpkgs, we should try to balance user and contributor interests.
