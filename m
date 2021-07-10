From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] node2nix: Remove `node_` prefix in buildNodePackage
Date: Sat, 10 Jul 2021 11:07:13 +0000
Message-ID: <129697.c877619224@nixpkgs.nixlore.dev>
In-Reply-To: <129697@nixpkgs.nixlore.dev>
References: <129697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129697#issuecomment-877619224
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opened https://github.com/svanderburg/node2nix/pull/243 . Should I override the source or apply the change as patch? **Edit:** turns out `buildNodePackage` hard-codes weird things so the question already resolves on a technical standpoint. I overrode the source.
