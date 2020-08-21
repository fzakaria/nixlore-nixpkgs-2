From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: Give it a `pname`
Date: Fri, 21 Aug 2020 03:06:55 +0000
Message-ID: <95875.c678012500@nixpkgs.nixlore.dev>
In-Reply-To: <95875@nixpkgs.nixlore.dev>
References: <95875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95875#issuecomment-678012500
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No needed for #95870 in the end: `(builtins.parseDrvName name).name` returns what I was looking for!
(I just... did not know about it :disappointed: )

So, I don't see clear incentive (or reason at all) to break the current behavior, or even expose more attributes.
