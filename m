From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] migra: init at 3.0.1647431138
Date: Sun, 10 Sep 2023 22:42:22 +0000
Message-ID: <253004.r1618934244@nixpkgs.nixlore.dev>
In-Reply-To: <253004@nixpkgs.nixlore.dev>
References: <253004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253004#pullrequestreview-1618934244
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Impressive! Welcome to nixpkgs!

Please view [this opinionated guide](https://github.com/jtojnar/nixpkgs-hammering/blob/main/explanations/attribute-ordering.md) regarding the order of attributes in your derivation. 

It's absolute, but in general you want native build inputs, followed by propagated inputs, then check inputs. As you read the derivation from top to bottom you want the relevant bits to show up in chronological order.

Please also try to switch to the upstream repositories to fetch the tests properly.
