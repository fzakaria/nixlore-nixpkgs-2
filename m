From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.cohttp*: 5.0.0 -> 5.1.0
Date: Mon, 17 Apr 2023 19:21:10 +0000
Message-ID: <226657.c1511956603@nixpkgs.nixlore.dev>
In-Reply-To: <226657@nixpkgs.nixlore.dev>
References: <226657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226657#issuecomment-1511956603
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In addition to the “things done” above, I have built those packages on `aarch64-darwin` and `x86_64-darwin`. However, building `cohttp-mirage` fails there because of a dependency not building correctly. (The other `cohttp-*` packages build just fine.) The dependency in question is `arp-3.0.0` and it seems like only its tests are failing. What shall I do in such a situation?

Imo we can disable tests on `arp` if we're on Darwin. I don't have a Darwin machine available currently but just to be sure, it's broken on `master` as well?
