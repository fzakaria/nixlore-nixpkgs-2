From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/frp: init frp module with a test
Date: Fri, 08 Sep 2023 12:51:33 +0000
Message-ID: <253995.r1617405042@nixpkgs.nixlore.dev>
In-Reply-To: <253995@nixpkgs.nixlore.dev>
References: <253995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253995#pullrequestreview-1617405042
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please check my reviews in the original PR about:
- dependencies on the network(-online).target
- redundant hardening options implied by `DynamicUser` (On, why do you remove `DynamicUser`?  Please add it back.  It should be used if possible.)


Suggestions:
- `services.frp-client` and `services.frp-server` are almost the same.  It would be great to merge them into one module.
- Implement secret-handling logic
