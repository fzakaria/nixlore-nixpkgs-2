From: "zaldnoay" <zaldnoay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/frp: init frp module with a test
Date: Fri, 08 Sep 2023 15:25:23 +0000
Message-ID: <253995.c1711845387@nixpkgs.nixlore.dev>
In-Reply-To: <253995@nixpkgs.nixlore.dev>
References: <253995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253995#issuecomment-1711845387
X-GitHub-Login: zaldnoay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> dependencies on the network(-online).target

The original author marked this issue as solved, so I missed this comment. I'll correct it later.


> * redundant hardening options implied by `DynamicUser` (On, why do you remove `DynamicUser`?  Please add it back.  It should be used if possible.)

Oh, I misunderstood what you meant in the original PR, and I will modify the hardening options later.

> * `services.frp-client` and `services.frp-server` are almost the same.  It would be great to merge them into one module.

Good idea, but if I refactor the frp module, do I need to create a new PR or update it to this PR?
