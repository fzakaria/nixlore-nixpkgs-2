From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] sage: update test expectations (sympy and ipywidgets upgrades)
Date: Sat, 24 Sep 2022 22:39:58 +0000
Message-ID: <192832.c1257077069@nixpkgs.nixlore.dev>
In-Reply-To: <192832@nixpkgs.nixlore.dev>
References: <192832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192832#issuecomment-1257077069
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As has been the case since June, Sage tests are broken on aarch64. It seems like the GAP update (#192548) will fix that, but there are some remaining packaging issues to be dealt with. It's all a bit spooky because the last GAP update was in May 2021 and the deadlocks started happening in June 2022, but I'll take it :) Probably some strange interaction between a nondeterministic GC bug fixed in GAP 4.12.0 and some hardware/kernel change.
