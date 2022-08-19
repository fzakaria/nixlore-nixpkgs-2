From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netbird: init at 0.8.9
Date: Fri, 19 Aug 2022 06:12:03 +0000
Message-ID: <186669.r1078321595@nixpkgs.nixlore.dev>
In-Reply-To: <186669@nixpkgs.nixlore.dev>
References: <186669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186669#pullrequestreview-1078321595
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I am not really qualified to review the NixOS module, and the packages look fine. But following https://nixos.org/manual/nixpkgs/unstable/#reviewing-contributions-new-modules, I think the module needs `meta.doc`. 

Also, I think there can be another option `enableUi` to also install and setup the UI package.

BTW, what is the easiest way to test a module PR without messing too much with existing system config?
